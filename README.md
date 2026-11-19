### Ma. Roselyn Angela L. Sapno
### 2024-1005018
### INF241
#

### Laboratory 0: Discussion

One of the challenges I encountered when setting up Flutter was making sure that the SDK was installed properly and that its path was added correctly to the environment variables. I also needed to check if everything required for Flutter was already installed. I used the flutter doctor -v command to see if my setup was okay and if there were any missing components. I also had to make sure that I selected the right device before running my project. After following the instructions, I was able to create my Flutter project using the empty template and run the application. This activity helped me become more familiar with the Flutter setup process and the tools needed to start developing. For my next projects, I will make sure to check the environment variables, installed dependencies, and device configuration first so I won't have to deal with as many setup problems while developing.

### Laboratory 1: Discussion

In this activity, I used Flutter's Image.asset() to display images from my project's assets folder in the newsfeed_card.dart file. For the profile picture, I used CircleAvatar together with AssetImage so that the user's picture would appear in a circular shape. I also made the post image dynamic by using the hasImage boolean and the optional postImagePath parameter. If the post has an image and a valid image path is provided, the actual image will be displayed. If the post is supposed to have an image but no image path is provided, a placeholder will appear instead. If the post does not have an image, that part will simply not be displayed. I also changed the Like, Comment, and Share buttons using TextButton.icon and added the number of likes, comments, and shares to make the newsfeed look more like Facebook. Through this activity, I learned how to add images from assets, use conditions to control what appears on a post, and reuse the same widget for different newsfeed posts.