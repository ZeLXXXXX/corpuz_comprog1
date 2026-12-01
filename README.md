# corpuz_comprog1

A new Flutter project.
To integrate the image dynamically in newsfeed_card.dart, I passed an optional postImageUrl parameter into NewsfeedCard and handed it off to _PostImageWidget. If postImageUrl is null or empty, it just returns SizedBox.shrink() so nothing extra shows up; if there's a link, it displays the image using Image and NetworkImage with a quick loading spinner and fallback if it fails.