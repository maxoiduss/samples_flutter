// flutter_bootstrap.js
// This script bootstraps the Flutter web app by loading the compiled output of main.dart (main.dart.js).

(function() {
  // Show a loading indicator if it exists
  var loadingElem = document.getElementById('loading');
  if (loadingElem) loadingElem.style.display = 'block';

  // Create a script element to load the compiled Dart entry point
  var script = document.createElement('script');
  script.src = 'main.dart.js'; // This is the compiled output of main.dart
  script.type = 'application/javascript';
  script.onload = function() {
    // Hide loading indicator when Flutter is ready
    if (loadingElem) loadingElem.style.display = 'none';
  };
  script.onerror = function() {
    if (loadingElem) loadingElem.innerText = 'Failed to load Flutter app.';
  };
  document.body.appendChild(script);
})();