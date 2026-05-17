function fn() {
    var env = karate.env || 'dev';

    var config = {
        libraryUrl: 'https://rahulshettyacademy.com/Library'
    };

    karate.configure('connectTimeout', 5000);
    karate.configure('readTimeout', 10000);

    return config;
}
