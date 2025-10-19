'use strict';
const MANIFEST = 'flutter-app-manifest';
const TEMP = 'flutter-temp-cache';
const CACHE_NAME = 'flutter-app-cache';

const RESOURCES = {"assets/AssetManifest.bin": "59e75f52201c5cbb3e93154092f984c8",
"assets/AssetManifest.json": "d2dea79955c1040e46afa5f5c7d4156d",
"assets/assets/anime.png": "d41b56b9e3f77ae9bd4558bae3188d38",
"assets/assets/animixplay-bg-1.jpg": "0182419e6297d7a8e75703985c29c926",
"assets/assets/attackontitan.png": "48de40c096ddc16343e532573b883146",
"assets/assets/bg-footer.jpg": "2cfc72aa5c78f234e0df2cf848b05150",
"assets/assets/bg-index2.jpg": "8657516037295f97cc26b5f8b88e9730",
"assets/assets/chainsawman.png": "7fc2188fa49700f6015f2418b5fbcd31",
"assets/assets/deathnote.png": "f2d22e0a214b824d03ee865525f0a592",
"assets/assets/demonslayer.png": "aef623f0d4cfbdabee149bd7cf117ecd",
"assets/assets/dropbox.png": "5ff763bcabbafbf24b31cb91fdef231d",
"assets/assets/fonts/AvenirLTProBook.otf": "e899c1f1fe23835bfc27bb898ff94d8b",
"assets/assets/fonts/AvenirLTProHeavy.otf": "31301b64b0e8f744a184acd8f3769cc1",
"assets/assets/fonts/AvenirLTProMedium.otf": "c4e0137cdf6a556d6021cd64e2956152",
"assets/assets/fonts/AvenirLTProRoman.otf": "833739a8ba3238630b2376b30a521bde",
"assets/assets/google.png": "ca2f7db280e9c773e341589a81c15082",
"assets/assets/images/background.png": "7a42d300011d8fafacdebaf23241a807",
"assets/assets/images/contact_icon.png": "856b95eb03d60fa2576140e4c3d034b9",
"assets/assets/logo.png": "4075875fd845175c1422a370f1f98a50",
"assets/assets/mega.png": "2f57e7b026fa0390eacfa0c016678723",
"assets/assets/naruto.png": "851265b1d08daa7c2aa5b7232da672d4",
"assets/assets/onepiece.png": "20261155a64e9e47c657614d17bb69ff",
"assets/assets/promo.png": "00758d79aff456d3a99a8fc91ce48e36",
"assets/FontManifest.json": "9417f5b7b9772c79d880f40fc64851ac",
"assets/fonts/MaterialIcons-Regular.otf": "e1e0b65ec14a942632206a6c8eda450d",
"assets/NOTICES": "8c08b60e8866dd440cc40dc9fd9275ca",
"assets/packages/cupertino_icons/assets/CupertinoIcons.ttf": "57d849d738900cfd590e9adc7e208250",
"assets/shaders/ink_sparkle.frag": "f8b80e740d33eb157090be4e995febdf",
"canvaskit/canvaskit.js": "76f7d822f42397160c5dfc69cbc9b2de",
"canvaskit/canvaskit.wasm": "f48eaf57cada79163ec6dec7929486ea",
"canvaskit/chromium/canvaskit.js": "8c8392ce4a4364cbb240aa09b5652e05",
"canvaskit/chromium/canvaskit.wasm": "fc18c3010856029414b70cae1afc5cd9",
"canvaskit/skwasm.js": "1df4d741f441fa1a4d10530ced463ef8",
"canvaskit/skwasm.wasm": "6711032e17bf49924b2b001cef0d3ea3",
"canvaskit/skwasm.worker.js": "19659053a277272607529ef87acf9d8a",
"favicon.png": "e5afcad516d8e1298facefe4031a82b0",
"flutter.js": "6b515e434cea20006b3ef1726d2c8894",
"icons/Icon-192.png": "c290d201a67857ba1f37389f911f6380",
"icons/Icon-512.png": "20528e41ff831c52e9664127fbb63995",
"icons/Icon-maskable-192.png": "c290d201a67857ba1f37389f911f6380",
"icons/Icon-maskable-512.png": "20528e41ff831c52e9664127fbb63995",
"index.html": "a8d69919e5d4bde4063c8196dfe355ee",
"/": "a8d69919e5d4bde4063c8196dfe355ee",
"main.dart.js": "203df5242cf8d166ec3cc14d14adfc16",
"manifest.json": "34d7a93a24a9edfdcbc76b9763f73a11",
"version.json": "420e28625f74334c7c6bbdb7f96c036e"};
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
