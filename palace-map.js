// Copyright 2026 Paul Maddern (paul@arcadegeek.co.uk)
(function () {
  function init() {
    var el = document.getElementById('palace-map-viewer');
    if (!el || typeof OpenSeadragon === 'undefined') {
      return;
    }
    var viewer = OpenSeadragon({
      id: 'palace-map-viewer',
      prefixUrl: '',
      tileSources: '../images/palace-map.dzi',
      background: '#000000',
      showNavigationControl: false,
      showNavigator: true,
      navigatorPosition: 'BOTTOM_RIGHT',
      navigatorAutoFade: false,
      navigatorSizeRatio: 0.18,
      visibilityRatio: 0.8,
      constrainDuringPan: true,
      homeFillsViewer: false,
      minZoomImageRatio: 0.4,
      maxZoomPixelRatio: 2,
      immediateRender: true,
      animationTime: 0.3,
      imageSmoothingEnabled: false,
      gestureSettingsMouse: {
        clickToZoom: false,
        dblClickToZoom: true,
        flickEnabled: true
      }
    });
    viewer.addHandler('open', function () {
      var viewport = viewer.viewport;
      var box = viewport.getContainerSize();
      // Start at the top of the map, with its full width in view.
      viewport.fitBounds(
        new OpenSeadragon.Rect(0, 0, 1, box.y / box.x), true);
    });
    if (viewer.drawer && viewer.drawer.setImageSmoothingEnabled) {
      viewer.drawer.setImageSmoothingEnabled(false);
    }
  }

  if (document.readyState === 'loading') {
    document.addEventListener('DOMContentLoaded', init);
  } else {
    init();
  }
})();
