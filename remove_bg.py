from PIL import Image

def remove_white_background(input_path, output_path):
    # Open the image and convert it to RGBA
    img = Image.open(input_path).convert("RGBA")
    data = img.getdata()
    
    new_data = []
    for item in data:
        # If the pixel is pure white or close to it, make it transparent
        # item is (R, G, B, A)
        if item[0] > 230 and item[1] > 230 and item[2] > 230:
            new_data.append((255, 255, 255, 0))
        else:
            new_data.append(item)
            
    img.putdata(new_data)
    img.save(output_path, "PNG")

input_file = r"C:\Users\Pongo\.gemini\antigravity-ide\brain\41161370-40a5-4cf2-abae-71aff0d27ab1\media__1783245124863.jpg"
output_file = r"D:\healthself_mobile\assets\images\logo.png"

remove_white_background(input_file, output_file)
print("Background removed successfully.")
