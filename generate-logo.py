#!/usr/bin/env python3
"""Generate a simple PNG logo for Nexus Linux (no external dependencies)."""
import struct, zlib, os

def create_png(width, height, pixels):
    """Create a PNG file from raw RGBA pixel data."""
    def chunk(chunk_type, data):
        c = chunk_type + data
        crc = zlib.crc32(c) & 0xffffffff
        return struct.pack(">I", len(data)) + c + struct.pack(">I", crc)
    
    # IHDR
    ihdr = struct.pack(">IIBBBBB", width, height, 8, 6, 0, 0, 0)
    # IDAT (compressed image data)
    raw = b""
    for y in range(height):
        raw += b"\x00"  # filter type 0
        for x in range(width):
            idx = (y * width + x) * 4
            raw += bytes(pixels[idx:idx+4])
    idat = zlib.compress(raw, 9)
    # IEND
    png = b"\x89PNG\r\n\x1a\n"
    png += chunk(b"IHDR", ihdr)
    png += chunk(b"IDAT", idat)
    png += chunk(b"IEND", b"")
    return png

def draw_logo(size):
    """Draw a simple Nexus logo (blue circle with white N)."""
    pixels = [0] * (size * size * 4)
    
    cx, cy = size // 2, size // 2
    r = size // 2 - 4
    
    for y in range(size):
        for x in range(size):
            idx = (y * size + x) * 4
            dx, dy = x - cx, y - cy
            dist = (dx*dx + dy*dy) ** 0.5
            
            # Background circle
            if dist <= r:
                # Blue gradient
                t = dist / r
                pixels[idx] = int(0 + t * 0)      # R
                pixels[idx+1] = int(103 + t * (-20))  # G
                pixels[idx+2] = int(192 + t * (-30))  # B
                pixels[idx+3] = 255
            else:
                pixels[idx+3] = 0  # transparent
            
            # White N shape
            # Left bar
            if -r*0.4 <= dx <= -r*0.25 and -r*0.45 <= dy <= r*0.45:
                pixels[idx] = 255; pixels[idx+1] = 255; pixels[idx+2] = 255; pixels[idx+3] = 255
            # Right bar
            if r*0.25 <= dx <= r*0.4 and -r*0.45 <= dy <= r*0.45:
                pixels[idx] = 255; pixels[idx+1] = 255; pixels[idx+2] = 255; pixels[idx+3] = 255
            # Diagonal
            if -r*0.25 <= dx <= r*0.25:
                # Check if on diagonal
                slope = dy / (dx + 0.001) if dx != 0 else 0
                if abs(slope - 1.8) < 0.5 and -r*0.4 <= dy <= r*0.4:
                    pixels[idx] = 255; pixels[idx+1] = 255; pixels[idx+2] = 255; pixels[idx+3] = 255
    
    return pixels

# Generate logo in multiple sizes
sizes = [16, 32, 48, 64, 128, 256]
out_dir = "config/includes.chroot/usr/share/icons"
os.makedirs(out_dir, exist_ok=True)

for size in sizes:
    pixels = draw_logo(size)
    png_data = create_png(size, size, pixels)
    filename = f"{out_dir}/nexus-logo-{size}.png"
    with open(filename, "wb") as f:
        f.write(png_data)
    print(f"Created {filename}")

# Also create a 256x256 as the main logo
pixels = draw_logo(256)
png_data = create_png(256, 256, pixels)
with open(f"{out_dir}/nexus-logo.png", "wb") as f:
    f.write(png_data)
print(f"Created {out_dir}/nexus-logo.png")

print("Done!")
