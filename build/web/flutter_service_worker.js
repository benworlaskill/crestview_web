'use strict';
const MANIFEST = 'flutter-app-manifest';
const TEMP = 'flutter-temp-cache';
const CACHE_NAME = 'flutter-app-cache';

const RESOURCES = {"assets/AssetManifest.bin": "affc12506898c373e69a3106511022c2",
"assets/AssetManifest.bin.json": "9bac530253032c2eda19ce90fb56d2f3",
"assets/clone/about-1.jpg": "bed28ddd2a204b473511e6a79fb510c2",
"assets/clone/about-us.png": "d74dd3f9861af3d62759d19545d23f06",
"assets/clone/about-us2.png": "d74dd3f9861af3d62759d19545d23f06",
"assets/clone/aisha-grant.png": "6fac073a55a682de66db0c0e6e356a84",
"assets/clone/alan-lee.png": "296146747e8089f9a5c5a16b07068dfe",
"assets/clone/alexis-monroe.png": "f3b4a2c43e9afe3a7771397a732a2d05",
"assets/clone/alicia-thompson.png": "cac4b9c2e0867ffa23d88ffe73c9d311",
"assets/clone/amelia-westbrook.png": "0af1dcd261b9f532eb11d6a544928741",
"assets/clone/amelia.png": "17498c38150ec9bf8a6ed997eb5c3ced",
"assets/clone/andre-wallace.png": "a638c5906ff76df1a61d6be3e558efd7",
"assets/clone/barron's.png": "efcfb459aea04e159e050b311f93ac8a",
"assets/clone/bianca-davis.png": "0b9318be74c1db58264a7d5464d6a467",
"assets/clone/brandon-okoro.png": "20c624ef7e1796159ac887b0cd95b420",
"assets/clone/brian-hsu.png": "2a5548c6c82e2644f405568201038a1f",
"assets/clone/business-man.png": "68aecef03d591e5337df3529fea1e355",
"assets/clone/carlos-herrera.png": "51864d057face349d51ed93dc4a61d03",
"assets/clone/carousel-1.jpg": "2ac050411e533b42ad59eb2a72299ae5",
"assets/clone/carousel-2.jpg": "7c44b60f72ea68d7341358061e9c25c8",
"assets/clone/carousel-3.jpg": "b8db7a09006683eae5b5174b6efce5f1",
"assets/clone/cassandra-brooks.png": "9b86d7d14cfe50a7fb0a1622987e42ee",
"assets/clone/cfa.png": "b000707c7f932a905306adcafde97ba5",
"assets/clone/cfam.png": "c86b233a9a5151b3eff3f92d6f31372b",
"assets/clone/CFP.png": "3dae6cd24d62b29d74e7917ec93286bc",
"assets/clone/chandler.png": "b2fdff939fa01720a4de0ea789fe5494",
"assets/clone/chfc.png": "a908cdca7962b4d22614c4eede3735e3",
"assets/clone/core.webp": "f467416d174387d2f4c25d02bbbd5845",
"assets/clone/crest.png": "3424ab16aad6bce84d71d64b287193b3",
"assets/clone/crest2.png": "2a8f5328dad67ea878493f99d8a26dfa",
"assets/clone/daniel-price.png": "e72fdc25ea5286ce9b43a9a038b655ed",
"assets/clone/dante.png": "bbab5d09a14d6b509e7d6323a17ad482",
"assets/clone/darius-coleman.png": "77ca79b6f4ee4be786a4e6ff3973af56",
"assets/clone/david-nguyen.png": "64e477d503fd9fcb1a0ae1fc730aa43b",
"assets/clone/devon.png": "41c5539f2c1b6b5e00da6ef920348b4c",
"assets/clone/emily-yoon.png": "45fd0c4e861d6053627f512962e19c26",
"assets/clone/eric-zhang.png": "3a72b5bf9e6454b0f167bb59abb2e2bd",
"assets/clone/eric-zhao.png": "3068250f3eb8c9b30cc80f4c3599faee",
"assets/clone/ethan-doyle.png": "9e543956efa0c6bbd374035fab879781",
"assets/clone/evelyn-carter.png": "6c217d68359341ced0d953697b5a97cc",
"assets/clone/evelyn-kim.png": "af1a852b1c3396a7014ff31d1a9cc356",
"assets/clone/fields.png": "4a685357a55f2f5d945116e920d02fec",
"assets/clone/forbes.png": "e5864a3cd83206859ae249e67844635b",
"assets/clone/george-whitman.png": "1fa604c1945b10c9e3c0f75bcaed41a1",
"assets/clone/grace-chen.png": "796e2568f1000f0af99bbfb0ac374038",
"assets/clone/greg-daniel.png": "5786c21081e023e2e7c60447fa975af8",
"assets/clone/helen-park.png": "f5e1207ce8e4844d51f735a1ad5d3933",
"assets/clone/henry-foster.png": "f4866390c087bb3b61428eb9a0fdb2c7",
"assets/clone/henry-lasker.png": "278fb9e747a881e26a2c50764b887ad5",
"assets/clone/icon-1.png": "46b7c46ffc00506543399232a7a27d22",
"assets/clone/icon-2.png": "37919f0a66f4849d05632f4e2fc9f20f",
"assets/clone/isaac-jefferson.png": "ed482732c33bbc8b3fd65a77c77017c1",
"assets/clone/janelle-harris.png": "059b2967738d29902848c93e35f2568c",
"assets/clone/jason-liu.png": "2be5826b18352da7ca73d26e1db63e13",
"assets/clone/jonathan-blake.png": "94b333aaef10678034cda9c4dba1971d",
"assets/clone/jonathan-lee.png": "89b84f5bfd5b33e30dbedfe69936af8b",
"assets/clone/jonathan-lin.png": "782282de8a52972e7b52315857c059ae",
"assets/clone/jordan-lewis.png": "c8845740d3118bf0aa4823d716e89bf9",
"assets/clone/jordan-miles.png": "4a4e07b2711ed2599ba801687f77b4c6",
"assets/clone/julia-benson.png": "6733f3fef2ef1e535ba793ea8385a094",
"assets/clone/katherine-blake.png": "72f0181d72a1cdc284d4a5a7daacea5e",
"assets/clone/kevin-walsh.png": "e468dc652fe9db9cb38bf910ae506be7",
"assets/clone/laura-fenwick.png": "f2f2ede20c9c89bbd97ce6b6c615a43b",
"assets/clone/marcus-boyd.png": "2dcab01e2e4f4ff6f498087eeaed3aae",
"assets/clone/marcus-hill.png": "6218923b273d2a555cb6bbdd35a46955",
"assets/clone/megan-sinclair.png": "6b05fd05b09163a51e36c86a48210c63",
"assets/clone/michael-chen.png": "e915a68051d3ee706d1143d6f6f3b9a3",
"assets/clone/michael-raynor.png": "63a0729e3d2b497d6630d45fb17c491e",
"assets/clone/michelle-bryant.png": "05c01c1a1df79942da9217eac44cf696",
"assets/clone/michelle-wong.png": "12fcfee8a58279a3956575ad7de6bdb0",
"assets/clone/naomi-li.png": "f9447aeeb2104e9d8dfb62294f39d18c",
"assets/clone/napfa.png": "3e69c7976923d4728d6e615f7905b094",
"assets/clone/natalie-roberts.png": "6bb3bc9facf91b3eb22706d94abbd538",
"assets/clone/nathan-cross.png": "ccde3b91d89a5e839919baa383697bec",
"assets/clone/nwosu.png": "9b1d78e3910eda483d265ba0074b1573",
"assets/clone/olivia-walker.png": "d994e11accd1832bf07e9e9c7cf2fd59",
"assets/clone/olivia-zhang.png": "8aec49e94f1346f9050381bdba5c2afc",
"assets/clone/patel.png": "efdaef7fb1e0c80502389e0d60c19b1d",
"assets/clone/patricia-monroe.png": "add1f46ab2733b60cbe0fca26a585c70",
"assets/clone/priya-shen.png": "a7a184dc046a93aceb8629744c6dd182",
"assets/clone/racheal-ellis.png": "32e53d0dc197f0ab114a919a7338fdb5",
"assets/clone/rachel-levin.png": "d417f1cd938a0f98882d36378818a187",
"assets/clone/rebecca-lyons.png": "fcfaed346b5f6a2ec5070c006c54ffc3",
"assets/clone/samantha-greene.png": "eb4ea4e605f053a33100cd5fbf4e8dbb",
"assets/clone/sarah-delgado.png": "f9d72a4d1d0c9602ba72372e1163a76f",
"assets/clone/sophia-reynolds.png": "16ec3b77434368400c0aca66f935fa25",
"assets/clone/steven-carr%2520copy.png": "33f80ce4a1b79de5359a75af955ef8a8",
"assets/clone/steven-carr.png": "33f80ce4a1b79de5359a75af955ef8a8",
"assets/clone/team-1.jpg": "02e78eb99199e73e9923616748c11e41",
"assets/clone/team-2.jpg": "63abf0bfc9de5c85091999059deec09d",
"assets/clone/team-3.jpg": "3607f904886db41b1dacba0d9712d9f0",
"assets/clone/team-4.jpg": "129587d6dd3c95455ac39f5f956ce94f",
"assets/clone/thomas-whitaker.png": "ba39d6d2808a7d4ba4b462f1cec6476a",
"assets/clone/wealthmgmt.png": "35745817240dd15bc3ed48d46fe58716",
"assets/clone/william-grant.png": "d717d29cf14227782ba585269132dcf0",
"assets/clone/wu.png": "e3aee3572be3863af109a6e251b6ba0e",
"assets/FontManifest.json": "dc3d03800ccca4601324923c0b1d6d57",
"assets/fonts/MaterialIcons-Regular.otf": "4d3dc04617a29124fdf9862ba9e06c94",
"assets/NOTICES": "c69ae3280494dc0998249834cadd85e4",
"assets/packages/cupertino_icons/assets/CupertinoIcons.ttf": "33b7d9392238c04c131b6ce224e13711",
"assets/shaders/ink_sparkle.frag": "ecc85a2e95f5e9f53123dcaf8cb9b6ce",
"assets/shaders/stretch_effect.frag": "40d68efbbf360632f614c731219e95f0",
"canvaskit/canvaskit.js": "8331fe38e66b3a898c4f37648aaf7ee2",
"canvaskit/canvaskit.js.symbols": "a3c9f77715b642d0437d9c275caba91e",
"canvaskit/canvaskit.wasm": "9b6a7830bf26959b200594729d73538e",
"canvaskit/chromium/canvaskit.js": "a80c765aaa8af8645c9fb1aae53f9abf",
"canvaskit/chromium/canvaskit.js.symbols": "e2d09f0e434bc118bf67dae526737d07",
"canvaskit/chromium/canvaskit.wasm": "a726e3f75a84fcdf495a15817c63a35d",
"canvaskit/skwasm.js": "8060d46e9a4901ca9991edd3a26be4f0",
"canvaskit/skwasm.js.symbols": "3a4aadf4e8141f284bd524976b1d6bdc",
"canvaskit/skwasm.wasm": "7e5f3afdd3b0747a1fd4517cea239898",
"canvaskit/skwasm_heavy.js": "740d43a6b8240ef9e23eed8c48840da4",
"canvaskit/skwasm_heavy.js.symbols": "0755b4fb399918388d71b59ad390b055",
"canvaskit/skwasm_heavy.wasm": "b0be7910760d205ea4e011458df6ee01",
"favicon.png": "44f477a0a4f228aec51febae845be525",
"flutter.js": "24bc71911b75b5f8135c949e27a2984e",
"flutter_bootstrap.js": "216fda41521d2ba550aa45d19d5b28dc",
"icons/apple-touch-icon.png": "7fcd850ca04613128544e9c40da55d10",
"icons/icon-192.png": "3f9fc142a842c477eae79af9b946e3d7",
"icons/icon-512.png": "d829b6f588f9dad3075b5bf87c96afa9",
"icons/icon-maskable-192.png": "3f9fc142a842c477eae79af9b946e3d7",
"icons/icon-maskable-512.png": "d829b6f588f9dad3075b5bf87c96afa9",
"index.html": "e18170f925677e5e9dee1646bace588d",
"/": "e18170f925677e5e9dee1646bace588d",
"main.dart.js": "c443f012de98594ca52ac890f5dc325b",
"manifest.json": "61f4c356a504fc397084449fb156185d",
"version.json": "09027b34dd88ff6d057f72c69007c9d0"};
// The application shell files that are downloaded before a service worker can
// start.
const CORE = ["main.dart.js",
"index.html",
"flutter_bootstrap.js",
"assets/AssetManifest.bin.json",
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
