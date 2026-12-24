// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cookie_expiration_response.dart';
import 'login_routes_response.dart';
import 'nonce_response.dart';
import 'token_store_response.dart';

/// The configuration settings of the login flow of users using ContainerApp Service Authentication/Authorization.
class const LoginResponse({
  /// External URLs that can be redirected to as part of logging in or logging out of the app. Note that the query string part of the URL is ignored.
  /// This is an advanced setting typically only needed by Windows Store application backends.
  /// Note that URLs within the current domain are always implicitly allowed.
  final pulumi.Input<List<String>?>? allowedExternalRedirectUrls,

  /// The configuration settings of the session cookie's expiration.
  final pulumi.Input<CookieExpirationResponse?>? cookieExpiration,

  /// The configuration settings of the nonce used in the login flow.
  final pulumi.Input<NonceResponse?>? nonce,

  /// &lt;code&gt;true&lt;/code&gt; if the fragments from the request are preserved after the login request is made; otherwise, &lt;code&gt;false&lt;/code&gt;.
  final pulumi.Input<bool?>? preserveUrlFragmentsForLogins,

  /// The routes that specify the endpoints used for login and logout requests.
  final pulumi.Input<LoginRoutesResponse?>? routes,

  /// The configuration settings of the token store.
  final pulumi.Input<TokenStoreResponse?>? tokenStore,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedExternalRedirectUrls': ?allowedExternalRedirectUrls,
      'cookieExpiration':
          ?pulumi.Input.mapOptionalInputValue<
            CookieExpirationResponse,
            Map<String, dynamic>
          >(cookieExpiration, (value) => value.toMap()),
      'nonce':
          ?pulumi.Input.mapOptionalInputValue<
            NonceResponse,
            Map<String, dynamic>
          >(nonce, (value) => value.toMap()),
      'preserveUrlFragmentsForLogins': ?preserveUrlFragmentsForLogins,
      'routes':
          ?pulumi.Input.mapOptionalInputValue<
            LoginRoutesResponse,
            Map<String, dynamic>
          >(routes, (value) => value.toMap()),
      'tokenStore':
          ?pulumi.Input.mapOptionalInputValue<
            TokenStoreResponse,
            Map<String, dynamic>
          >(tokenStore, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedExternalRedirectUrls: pulumi.decodeOptionalInput(
        map['allowedExternalRedirectUrls'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      cookieExpiration: pulumi.decodeOptionalObjectInput(
        map['cookieExpiration'],
        CookieExpirationResponse.fromMap,
      ),
      nonce: pulumi.decodeOptionalObjectInput(
        map['nonce'],
        NonceResponse.fromMap,
      ),
      preserveUrlFragmentsForLogins: pulumi.decodeOptionalInput(
        map['preserveUrlFragmentsForLogins'],
        pulumi.decodeBool,
      ),
      routes: pulumi.decodeOptionalObjectInput(
        map['routes'],
        LoginRoutesResponse.fromMap,
      ),
      tokenStore: pulumi.decodeOptionalObjectInput(
        map['tokenStore'],
        TokenStoreResponse.fromMap,
      ),
    );
  }
}
