PImage img;
void setup() {
  size(800, 600);
  img = loadImage("Birdpic.png"); // Replace with the image's file path
}

void draw() {
  background(255);
 //randomPixelManipulation(img); 

 
if(keyPressed){
   mousePixelManipulation(img); 
}
else{
 img = loadImage("Birdpic.png"); // Replace with the image's file path 
}
  image(img, 0, 0, width, height);
}




void randomPixelManipulation(PImage img) {
  img.loadPixels();

  for (int i = 0; i < img.pixels.length; i++) {
     //Randomly alter the color values of each pixel
    float r = red(img.pixels[i]);
    float g = green(img.pixels[i]);
    float b = blue(img.pixels[i]);

     //Apply random adjustments to the color channels
    r += random(-50, 50); // Adjust the range as needed
    g += random(-50, 50);
    b += random(-50, 50);

     //Ensure color values stay within the valid range (0-255)
    r = constrain(r, 0, 255);
    g = constrain(g, 0, 255);
    b = constrain(b, 0, 255);

    img.pixels[i] = color(r, g, b);
  }

  img.updatePixels();
}



void mousePixelManipulation(PImage img) {
  img.loadPixels();

  for (int i = 0; i < img.pixels.length; i++) {
     //Randomly alter the color values of each pixel
    float r = map(mouseX, 0, width, 0, 255);
    float g = map(mouseY, 0, width, 0, 255);
    float b = blue(img.pixels[i]);

     //Apply random adjustments to the color channels
    //r += random(-50, 50); // Adjust the range as needed
    //g += random(-50, 50);
    //b += random(-50, 50);

     //Ensure color values stay within the valid range (0-255)
    //r = constrain(r, 0, 255);
    //g = constrain(g, 0, 255);
    //b = constrain(b, 0, 255);

    img.pixels[i] = color(r, g, b);
  }

  img.updatePixels();
}
