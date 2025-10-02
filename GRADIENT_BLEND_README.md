# Flutter Video Gradient Blend Implementation

## What we created:

A Flutter video player widget that applies gradient background blending with a video that has a black background.

## Key Features:

1. **Gradient Background**: Full-screen gradient background with multiple colors (purple, blue, pink, teal)

2. **Video Blending**: The video player uses `ColorFiltered` widget with different blend modes to blend the gradient with the black areas of the video

3. **Multiple Blend Modes**: 
   - Screen (default) - works great with black backgrounds
   - Overlay
   - Color Dodge 
   - Lighten
   - Multiply
   - Soft Light

4. **Interactive Controls**:
   - Play/Pause button (purple FAB)
   - Blend mode toggle button (blue FAB with palette icon)
   - Tap the palette button to cycle through different blend modes

5. **Layered Effect**: 
   - Background gradient covers the entire screen
   - Video has ColorFiltered blending applied
   - Additional gradient overlay layers for more complex blending
   - Rounded corners with ClipRRect

## How it works:

The black background of the video becomes transparent or allows the gradient colors to show through using blend modes like `BlendMode.screen`. This creates a beautiful colorful effect where the gradient colors blend with the video content.

## Usage:

- Run the app and the video will start with a gradient background
- Tap the play button (bottom right) to play/pause the video
- Tap the palette button to cycle through different blend modes
- Check the debug console to see which blend mode is currently active

The effect works particularly well with videos that have black backgrounds as the blend modes can make the black areas show the gradient colors while preserving the video content.