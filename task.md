## Primary Task


Now this is a simplified project to demostrate how to port this old UIKit external screen logic or the gist of it to the new playercore.
you can take the VideoRenderLayer.swift as a placeholder layer of my player's rendering layer, and the ViewControlView.swift is the placeholder for the control layer.

I want you to
1. When external screen is connected, make the VideoRenderView/VideoRenderLayer shift to external screen.
2. Keep the video control on original screen.
3. On disconnect, put VideoRenderView/VideoRenderLayer back to main screen
4. Add a view to denote view is playing on external screen. 

