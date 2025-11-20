# Debugging SwiftUI View Updates and Data Flow

the project was build with the following:
- iOS 26+
- SwiftUI with Observation feature for better performance


This is a demo project that is used for a Youtube tutorial **3 Debug Tricks for SwiftUI in 2025!**
https://youtu.be/rFohlNeNAd0

Topics:
• How to visually identify which views are updating with Flash Update Regions
• Why views update and how to track state changes with _printChanges()
• How to use Instruments to analyze the complete update flow
• Best practices for @Observable and data flow optimization
• How to reduce unnecessary view updates by improving your app architecture

I will debug a real Todo app to demonstrate:
- Identifying excessive updates in lists
- Understanding SwiftUI's diffing process
- Optimizing @Observable usage
- Proper state management and data flow


## Features of the Reference Project

<p float="left">
  <img src="images/demoappui.jpg" width="40%" />
</p>


## View Tree Hierarchy

<p float="left">
  <img src="view_tree_hierarchy.jpeg" width="40%" />
</p>

