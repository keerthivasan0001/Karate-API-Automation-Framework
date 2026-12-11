
function fn() {

    var config = {
        baseUrl: 'https://restful-booker.herokuapp.com',
        username: 'admin',
        password: 'password123'
    };

    var authResult = karate.callSingle(
        'classpath:features/auth.feature',
        config
    );

    config.token = authResult.token;

    return config;
}
