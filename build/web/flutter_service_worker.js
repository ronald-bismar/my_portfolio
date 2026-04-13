'use strict';
const MANIFEST = 'flutter-app-manifest';
const TEMP = 'flutter-temp-cache';
const CACHE_NAME = 'flutter-app-cache';

const RESOURCES = {"assets/AssetManifest.bin": "d9225bce3b2c5f47b377fbc966ce713d",
"assets/AssetManifest.json": "b033d4cef3f6cdf2a74042c80d88a52a",
"assets/assets/fonts/Rubik-Bold.ttf": "6f755d180caef859e79b956cbc98a115",
"assets/assets/fonts/Rubik-ExtraBold.ttf": "857f003f083bdc2bfad69dbc61a8a883",
"assets/assets/fonts/Rubik-Medium.ttf": "b50cf80a20b522e81d3191ccfc6fb109",
"assets/assets/fonts/Rubik-Regular.ttf": "77e1892c02dc223f0f258e5038423318",
"assets/assets/fonts/Rubik-SemiBold.ttf": "5f5e8cf22017b0d39ccc641fd11d8b8d",
"assets/assets/fonts/SamsungOne-400.ttf": "4889669d08e2addfe6b66ca4a0297074",
"assets/assets/fonts/SamsungOne-700.ttf": "9880c5ab2b7844e855f285198c0bab05",
"assets/assets/fonts/SamsungSharpSans-Bold.ttf": "31af6b22017b69635b55ecd00339f923",
"assets/assets/icons/android.png": "112e8aa41375107bb88d81ec758d27b1",
"assets/assets/icons/firebase.png": "45ec5c8523c42019e2aa9fe5436750af",
"assets/assets/icons/flutter.png": "e02a6c427d3f2f6128219c4916cc4c6f",
"assets/assets/icons/nest.png": "7fd17ad0daed38004a3c61c608d00682",
"assets/assets/icons/sql.png": "54641e9f6affeee1d525a9af019622cc",
"assets/assets/icons/sqlite.png": "566f7359c0f36269664d9ef2e06d61ea",
"assets/assets/images/duolingo_icon.png": "ad048b43bb35ba9ec4bd2acf66d97e39",
"assets/assets/images/image_profile.jpeg": "c8e0ef00bf0c2cb1a55388487e437368",
"assets/assets/images/image_profile_cv.png": "dceea7fa0526cda026a462f0cccb0ed0",
"assets/assets/images/iphone.jpg": "92cfe787a805627ffe8db8c0f73778ed",
"assets/assets/images/linkedin_logo.png": "8bba0c240839a1fcdaec1eddc95e0a02",
"assets/assets/images/wallpaper.jpg": "c0c4cad794b612c9f6b68643b9e8a8de",
"assets/assets/images_projects/bismark_bikes.png": "192848005be27d38fcf22d4c5e1c287f",
"assets/assets/images_projects/bismark_bikes_design.png": "2aed364373e68cded68d0ba74950ebab",
"assets/assets/images_projects/choquelec.png": "af5217a54c8bf4005c2f82ae52247080",
"assets/assets/images_projects/compassion.png": "5ad681a2d531c9d8e50a16d08252be6c",
"assets/assets/images_projects/compassion_design.png": "ec0db3b9fd54d5b176429a5e709c5f72",
"assets/assets/images_projects/distribuidora_avila.png": "fe24f7153d2b2630f2dcee7fa5d80fdc",
"assets/assets/images_projects/energia4.0.png": "69b37dd94b809900601abee9ceeda155",
"assets/assets/images_projects/mediai.png": "51965c03a20c87a8090288777098d873",
"assets/assets/images_projects/mi_kasa.png": "df8171697442568ec2375821251355ab",
"assets/assets/images_projects/nextmacrosystem.png": "051364923bb001f4105c67e039f45b09",
"assets/assets/images_projects/reciclapp.png": "fe92566d19a049fe0ad60f259a76191b",
"assets/assets/video/video_profile.mp4": "f4c7288ef506afbe39f0c86f637fc05d",
"assets/FontManifest.json": "92e4fae03b147f230d39786f3f774ed1",
"assets/fonts/MaterialIcons-Regular.otf": "e7069dfd19b331be16bed984668fe080",
"assets/NOTICES": "5a3240de1373703d3f53294f9ffe68f8",
"assets/packages/cupertino_icons/assets/CupertinoIcons.ttf": "b93248a553f9e8bc17f1065929d5934b",
"assets/shaders/ink_sparkle.frag": "f8b80e740d33eb157090be4e995febdf",
"canvaskit/canvaskit.js": "5caccb235fad20e9b72ea6da5a0094e6",
"canvaskit/canvaskit.wasm": "d9f69e0f428f695dc3d66b3a83a4aa8e",
"canvaskit/chromium/canvaskit.js": "ffb2bb6484d5689d91f393b60664d530",
"canvaskit/chromium/canvaskit.wasm": "393ec8fb05d94036734f8104fa550a67",
"canvaskit/skwasm.js": "95f16c6690f955a45b2317496983dbe9",
"canvaskit/skwasm.wasm": "d1fde2560be92c0b07ad9cf9acb10d05",
"canvaskit/skwasm.worker.js": "51253d3321b11ddb8d73fa8aa87d3b15",
"favicon.png": "5dcef449791fa27946b3d35ad8803796",
"flutter.js": "6b515e434cea20006b3ef1726d2c8894",
"icons/Icon-192.png": "ac9a721a12bbc803b44f645561ecb1e1",
"icons/Icon-512.png": "96e752610906ba2a93c65f8abe1645f1",
"icons/Icon-maskable-192.png": "c457ef57daa1d16f64b27b786ec2ea3c",
"icons/Icon-maskable-512.png": "301a7604d45b3e739efc881eb04896ea",
"index.html": "d274f46c3a47721423acd415ca6df12b",
"/": "d274f46c3a47721423acd415ca6df12b",
"main.dart.js": "5e586a7e07309b432ae9668d2cd74952",
"manifest.json": "d8fe34f7ae4c072a77b924e01dac8a50",
"version.json": "9b818ca9511483c901bed1545384376c"};
// The application shell files that are downloaded before a service worker can
// start.
const CORE = ["main.dart.js",
"index.html",
"assets/AssetManifest.json",
"assets/FontManifest.json"];

// During install, the TEMP cache is populated with the application shell files.
self.addEventListener("install", (event) => {
  self.skipWaiting();
  return event.waitUntil(
    caches.open(TEMP).then((cache) => {
      return cache.addAll(
        CORE.map((value) => new Request(value, {'cache': 'reload'})));
    })
  );
});
// During activate, the cache is populated with the temp files downloaded in
// install. If this service worker is upgrading from one with a saved
// MANIFEST, then use this to retain unchanged resource files.
self.addEventListener("activate", function(event) {
  return event.waitUntil(async function() {
    try {
      var contentCache = await caches.open(CACHE_NAME);
      var tempCache = await caches.open(TEMP);
      var manifestCache = await caches.open(MANIFEST);
      var manifest = await manifestCache.match('manifest');
      // When there is no prior manifest, clear the entire cache.
      if (!manifest) {
        await caches.delete(CACHE_NAME);
        contentCache = await caches.open(CACHE_NAME);
        for (var request of await tempCache.keys()) {
          var response = await tempCache.match(request);
          await contentCache.put(request, response);
        }
        await caches.delete(TEMP);
        // Save the manifest to make future upgrades efficient.
        await manifestCache.put('manifest', new Response(JSON.stringify(RESOURCES)));
        // Claim client to enable caching on first launch
        self.clients.claim();
        return;
      }
      var oldManifest = await manifest.json();
      var origin = self.location.origin;
      for (var request of await contentCache.keys()) {
        var key = request.url.substring(origin.length + 1);
        if (key == "") {
          key = "/";
        }
        // If a resource from the old manifest is not in the new cache, or if
        // the MD5 sum has changed, delete it. Otherwise the resource is left
        // in the cache and can be reused by the new service worker.
        if (!RESOURCES[key] || RESOURCES[key] != oldManifest[key]) {
          await contentCache.delete(request);
        }
      }
      // Populate the cache with the app shell TEMP files, potentially overwriting
      // cache files preserved above.
      for (var request of await tempCache.keys()) {
        var response = await tempCache.match(request);
        await contentCache.put(request, response);
      }
      await caches.delete(TEMP);
      // Save the manifest to make future upgrades efficient.
      await manifestCache.put('manifest', new Response(JSON.stringify(RESOURCES)));
      // Claim client to enable caching on first launch
      self.clients.claim();
      return;
    } catch (err) {
      // On an unhandled exception the state of the cache cannot be guaranteed.
      console.error('Failed to upgrade service worker: ' + err);
      await caches.delete(CACHE_NAME);
      await caches.delete(TEMP);
      await caches.delete(MANIFEST);
    }
  }());
});
// The fetch handler redirects requests for RESOURCE files to the service
// worker cache.
self.addEventListener("fetch", (event) => {
  if (event.request.method !== 'GET') {
    return;
  }
  var origin = self.location.origin;
  var key = event.request.url.substring(origin.length + 1);
  // Redirect URLs to the index.html
  if (key.indexOf('?v=') != -1) {
    key = key.split('?v=')[0];
  }
  if (event.request.url == origin || event.request.url.startsWith(origin + '/#') || key == '') {
    key = '/';
  }
  // If the URL is not the RESOURCE list then return to signal that the
  // browser should take over.
  if (!RESOURCES[key]) {
    return;
  }
  // If the URL is the index.html, perform an online-first request.
  if (key == '/') {
    return onlineFirst(event);
  }
  event.respondWith(caches.open(CACHE_NAME)
    .then((cache) =>  {
      return cache.match(event.request).then((response) => {
        // Either respond with the cached resource, or perform a fetch and
        // lazily populate the cache only if the resource was successfully fetched.
        return response || fetch(event.request).then((response) => {
          if (response && Boolean(response.ok)) {
            cache.put(event.request, response.clone());
          }
          return response;
        });
      })
    })
  );
});
self.addEventListener('message', (event) => {
  // SkipWaiting can be used to immediately activate a waiting service worker.
  // This will also require a page refresh triggered by the main worker.
  if (event.data === 'skipWaiting') {
    self.skipWaiting();
    return;
  }
  if (event.data === 'downloadOffline') {
    downloadOffline();
    return;
  }
});
// Download offline will check the RESOURCES for all files not in the cache
// and populate them.
async function downloadOffline() {
  var resources = [];
  var contentCache = await caches.open(CACHE_NAME);
  var currentContent = {};
  for (var request of await contentCache.keys()) {
    var key = request.url.substring(origin.length + 1);
    if (key == "") {
      key = "/";
    }
    currentContent[key] = true;
  }
  for (var resourceKey of Object.keys(RESOURCES)) {
    if (!currentContent[resourceKey]) {
      resources.push(resourceKey);
    }
  }
  return contentCache.addAll(resources);
}
// Attempt to download the resource online before falling back to
// the offline cache.
function onlineFirst(event) {
  return event.respondWith(
    fetch(event.request).then((response) => {
      return caches.open(CACHE_NAME).then((cache) => {
        cache.put(event.request, response.clone());
        return response;
      });
    }).catch((error) => {
      return caches.open(CACHE_NAME).then((cache) => {
        return cache.match(event.request).then((response) => {
          if (response != null) {
            return response;
          }
          throw error;
        });
      });
    })
  );
}
