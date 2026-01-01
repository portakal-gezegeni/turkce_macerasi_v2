'use strict';
const MANIFEST = 'flutter-app-manifest';
const TEMP = 'flutter-temp-cache';
const CACHE_NAME = 'flutter-app-cache';

const RESOURCES = {"index.html": "0dca8bf0a88a291ff6d89425d58d2315",
"/": "0dca8bf0a88a291ff6d89425d58d2315",
"main.dart.js": "ff64e9fc5d790a48ac45b6e0a4f33aa3",
".git/refs/heads/main": "5378edf9ea632a36fa152db049f214c5",
".git/refs/remotes/origin/main": "5378edf9ea632a36fa152db049f214c5",
".git/HEAD": "cf7dd3ce51958c5f13fece957cc417fb",
".git/config": "322e4aba7bcee0dbd7e18fa461da4acd",
".git/logs/refs/heads/main": "525550316611eda4558ef5076d7c4288",
".git/logs/refs/remotes/origin/main": "986adc8a97524754672e11d3d6c91f66",
".git/logs/HEAD": "525550316611eda4558ef5076d7c4288",
".git/index": "d8f1a4e0bb93d564127ace73bfd698e3",
".git/COMMIT_EDITMSG": "7061581a76d8721908be3ec6e5ecbd8e",
".git/objects/c6/3fefa05cafa1c8854948a9f3fcbc2540d0ff3b": "b89f044fb1e97528dd5851e850b290f9",
".git/objects/a9/cbd67fbbc1017409ef5657c62e3abe23342bc2": "78b58183e1826973a00d65a5534f2b80",
".git/objects/f2/04823a42f2d890f945f70d88b8e2d921c6ae26": "6b47f314ffc35cf6a1ced3208ecc857d",
".git/objects/ed/b55d4deb8363b6afa65df71d1f9fd8c7787f22": "886ebb77561ff26a755e09883903891d",
".git/objects/29/f22f56f0c9903bf90b2a78ef505b36d89a9725": "e85914d97d264694217ae7558d414e81",
".git/objects/98/0d49437042d93ffa850a60d02cef584a35a85c": "8e18e4c1b6c83800103ff097cc222444",
".git/objects/c4/016f7d68c0d70816a0c784867168ffa8f419e1": "fdf8b8a8484741e7a3a558ed9d22f21d",
".git/objects/3a/e92e5f6aaea0254e655406034db4244f3c5ba2": "458c498183e92edf0161bdd3b07011ea",
".git/objects/3a/bf18c41c58c933308c244a875bf383856e103e": "30790d31a35e3622fd7b3849c9bf1894",
".git/objects/d6/9c56691fbdb0b7efa65097c7cc1edac12a6d3e": "868ce37a3a78b0606713733248a2f579",
".git/objects/20/3a3ff5cc524ede7e585dff54454bd63a1b0f36": "4b23a88a964550066839c18c1b5c461e",
".git/objects/eb/9b4d76e525556d5d89141648c724331630325d": "37c0954235cbe27c4d93e74fe9a578ef",
".git/objects/4d/bf9da7bcce5387354fe394985b98ebae39df43": "534c022f4a0845274cbd61ff6c9c9c33",
".git/objects/4d/3589b5bc9a82f7af5efedf1ed82826e96450e3": "b6e23e3bdb8ce51fdab08e45f2314cf9",
".git/objects/63/71526abf5ed2f7ed19273baf7d052b346dee7e": "c7c513ee105f99f182402c90a9f5471b",
".git/objects/8a/aa46ac1ae21512746f852a42ba87e4165dfdd1": "1d8820d345e38b30de033aa4b5a23e7b",
".git/objects/ca/3bba02c77c467ef18cffe2d4c857e003ad6d5d": "316e3d817e75cf7b1fd9b0226c088a43",
".git/objects/b9/2a0d854da9a8f73216c4a0ef07a0f0a44e4373": "f62d1eb7f51165e2a6d2ef1921f976f3",
".git/objects/36/bedf0f78f83c755c962a51cb58b9b35ae75995": "0af737112445d51c40d7b495290cd2c1",
".git/objects/c8/4eb1297d6a7e61c50773f83fffaf37daced234": "5ed3a41239b4e62e736d404061f3e38e",
".git/objects/ac/2a09669f447d7e086d7072587094a60684cc14": "297851f6c1bc143ad6d5ab6eae467111",
".git/objects/2e/9a3c4df1155ed3c3dadae3a7a4c15a7ec50952": "c63f5fde1d98493f3a9d17dea0dc6c65",
".git/objects/e1/fdc39671b21f2d545c1edf9c127f717bf08bf8": "ca229f70f071db8082a9ced83d9c07b0",
".git/objects/d4/3532a2348cc9c26053ddb5802f0e5d4b8abc05": "3dad9b209346b1723bb2cc68e7e42a44",
".git/objects/e9/ebcc1645a266414882814ed8b5b8f3e48ed7b0": "5c051523460a107555604896da3ce4e3",
".git/objects/fe/3b987e61ed346808d9aa023ce3073530ad7426": "dc7db10bf25046b27091222383ede515",
".git/objects/e3/e9ee754c75ae07cc3d19f9b8c1e656cc4946a1": "14066365125dcce5aec8eb1454f0d127",
".git/objects/67/243ded57c79eec6f75d3cd17f99a7db046ac1a": "cdf7897b87da1cd9758927b2838d23bc",
".git/objects/b6/b8806f5f9d33389d53c2868e6ea1aca7445229": "b14016efdbcda10804235f3a45562bbf",
".git/objects/d1/f450df56f5ce7027dc86a4ab93422c542f9ad8": "60532ecf6bd051535e660fce35438284",
".git/objects/88/cfd48dff1169879ba46840804b412fe02fefd6": "e42aaae6a4cbfbc9f6326f1fa9e3380c",
".git/objects/02/1d4f3579879a4ac147edbbd8ac2d91e2bc7323": "9e9721befbee4797263ad5370cd904ff",
".git/objects/9f/2e2b50a230854e5bfbaa2b7854b3b29b5eff5c": "5b2ca00c3832c2341773fba56ffdc803",
".git/objects/e7/02b020271ac16d1936450b3ede6e12b0a4a470": "ab0a7a7ceac9bc03ac1fbb8b8b3f2bf6",
".git/objects/3d/7394f1b5fca15b14eadae94e75bff9d492cbcc": "b19554c4b80f5675e7fda9639b4a509f",
".git/objects/79/7b96234d839d69ba3e9e91914cd176cd124f52": "b81283808690d477a8bd19d607a4a668",
".git/objects/7a/6c1911dddaea52e2dbffc15e45e428ec9a9915": "f1dee6885dc6f71f357a8e825bda0286",
".git/objects/08/c629e019ff038d99eda20607cfe59024b317e7": "c3c3392458989a6cf896f7e1da6f56a5",
".git/objects/9e/3b4630b3b8461ff43c272714e00bb47942263e": "accf36d08c0545fa02199021e5902d52",
".git/objects/b7/49bfef07473333cf1dd31e9eed89862a5d52aa": "36b4020dca303986cad10924774fb5dc",
".git/objects/73/56897702227b9719620b82a88d2847c5030da0": "595bbe2cf071d79039dd631753e90718",
".git/objects/c5/f7ee9d7e5219a2c2afdc40b877b9e43e7aadf2": "96614e966db7a255ac9c3be85cd590a1",
".git/objects/48/09c2b1cab97ae62ef031318e0d8235d66a90f7": "f269850bf5516b835b6a617e6023d66a",
".git/objects/9b/3ef5f169177a64f91eafe11e52b58c60db3df2": "91d370e4f73d42e0a622f3e44af9e7b1",
".git/objects/66/711669215f4b3304491e40060503486b7e2e68": "3aa0f5e9f06dec53a3dab1777190e341",
".git/objects/4f/cbbeee3c08be93c115fc8eda4cba3a31b17c21": "ff6717cf8a3e1b7194b73c411e03303d",
".git/objects/4f/fbe6ec4693664cb4ff395edf3d949bd4607391": "2beb9ca6c799e0ff64e0ad79f9e55e69",
"canvaskit/skwasm_heavy.js.symbols": "3c01ec03b5de6d62c34e17014d1decd3",
"canvaskit/chromium/canvaskit.js": "5e27aae346eee469027c80af0751d53d",
"canvaskit/chromium/canvaskit.js.symbols": "193deaca1a1424049326d4a91ad1d88d",
"canvaskit/chromium/canvaskit.wasm": "24c77e750a7fa6d474198905249ff506",
"canvaskit/canvaskit.js": "140ccb7d34d0a55065fbd422b843add6",
"canvaskit/canvaskit.js.symbols": "58832fbed59e00d2190aa295c4d70360",
"canvaskit/skwasm.js": "1ef3ea3a0fec4569e5d531da25f34095",
"canvaskit/skwasm_heavy.wasm": "8034ad26ba2485dab2fd49bdd786837b",
"canvaskit/skwasm.wasm": "264db41426307cfc7fa44b95a7772109",
"canvaskit/canvaskit.wasm": "07b9f5853202304d3b0749d9306573cc",
"canvaskit/skwasm_heavy.js": "413f5b2b2d9345f37de148e2544f584f",
"canvaskit/skwasm.js.symbols": "0088242d10d7e7d6d2649d1fe1bda7c1",
"manifest.json": "56128fc6ec7568b99d6fc24cfa34a218",
"icons/Icon-512.png": "96e752610906ba2a93c65f8abe1645f1",
"icons/Icon-192.png": "ac9a721a12bbc803b44f645561ecb1e1",
"icons/Icon-maskable-192.png": "c457ef57daa1d16f64b27b786ec2ea3c",
"icons/Icon-maskable-512.png": "301a7604d45b3e739efc881eb04896ea",
"favicon.png": "5dcef449791fa27946b3d35ad8803796",
"flutter_bootstrap.js": "f99f8dc8a02c7eab1baac5b75384d3cc",
"version.json": "3403c35fca84eca212948d94138cef82",
"flutter.js": "888483df48293866f9f41d3d9274a779",
"assets/fonts/MaterialIcons-Regular.otf": "d6cef8de9af0645196c3239b9755f9c1",
"assets/NOTICES": "11fb8c935f088d6eb8854c2903173dc9",
"assets/AssetManifest.json": "e9933e3a51d01d4042f7234bfc195ebc",
"assets/AssetManifest.bin": "cc2eba351efc1ec13e8ee0a9d907dcbb",
"assets/shaders/ink_sparkle.frag": "ecc85a2e95f5e9f53123dcaf8cb9b6ce",
"assets/sounds/arka_plan.mp3": "55c15b3ed0ac35c1ea086dd0a6766ad3",
"assets/sounds/yanlis.mp3": "a6e91400c138579a690ce72e197a94fe",
"assets/sounds/dogru.mp3": "b243907e548607daa5346111269c7082",
"assets/images/giris_arka_plan.png": "2cb5f6fc828ae2d75090a5fa7996f442",
"assets/AssetManifest.bin.json": "98c2dc05b82055a9f476aaf8a9848256",
"assets/FontManifest.json": "7b2a36307916a9721811788013e65289",
"assets/assets/sounds/arka_plan.mp3": "55c15b3ed0ac35c1ea086dd0a6766ad3",
"assets/assets/sounds/yanlis.mp3": "a6e91400c138579a690ce72e197a94fe",
"assets/assets/sounds/dogru.mp3": "b243907e548607daa5346111269c7082",
"assets/assets/images/giris_arka_plan.png": "2cb5f6fc828ae2d75090a5fa7996f442"};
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
