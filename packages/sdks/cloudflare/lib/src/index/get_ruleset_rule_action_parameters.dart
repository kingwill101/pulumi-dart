// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_ruleset_rule_action_parameters_algorithm.dart';
import 'get_ruleset_rule_action_parameters_autominify.dart';
import 'get_ruleset_rule_action_parameters_browser_ttl.dart';
import 'get_ruleset_rule_action_parameters_cache_key.dart';
import 'get_ruleset_rule_action_parameters_cache_reserve.dart';
import 'get_ruleset_rule_action_parameters_cookie_field.dart';
import 'get_ruleset_rule_action_parameters_edge_ttl.dart';
import 'get_ruleset_rule_action_parameters_from_list.dart';
import 'get_ruleset_rule_action_parameters_from_value.dart';
import 'get_ruleset_rule_action_parameters_headers.dart';
import 'get_ruleset_rule_action_parameters_immutable.dart';
import 'get_ruleset_rule_action_parameters_matched_data.dart';
import 'get_ruleset_rule_action_parameters_max_age.dart';
import 'get_ruleset_rule_action_parameters_must_revalidate.dart';
import 'get_ruleset_rule_action_parameters_must_understand.dart';
import 'get_ruleset_rule_action_parameters_no_cache.dart';
import 'get_ruleset_rule_action_parameters_no_store.dart';
import 'get_ruleset_rule_action_parameters_no_transform.dart';
import 'get_ruleset_rule_action_parameters_origin.dart';
import 'get_ruleset_rule_action_parameters_origin_range_requests.dart';
import 'get_ruleset_rule_action_parameters_overrides.dart';
import 'get_ruleset_rule_action_parameters_private.dart';
import 'get_ruleset_rule_action_parameters_proxy_revalidate.dart';
import 'get_ruleset_rule_action_parameters_public.dart';
import 'get_ruleset_rule_action_parameters_raw_response_field.dart';
import 'get_ruleset_rule_action_parameters_request_field.dart';
import 'get_ruleset_rule_action_parameters_response.dart';
import 'get_ruleset_rule_action_parameters_response_field.dart';
import 'get_ruleset_rule_action_parameters_serve_stale.dart';
import 'get_ruleset_rule_action_parameters_smaxage.dart';
import 'get_ruleset_rule_action_parameters_sni.dart';
import 'get_ruleset_rule_action_parameters_stale_if_error.dart';
import 'get_ruleset_rule_action_parameters_stale_while_revalidate.dart';
import 'get_ruleset_rule_action_parameters_transformed_request_field.dart';
import 'get_ruleset_rule_action_parameters_uri.dart';
import 'get_ruleset_rule_action_parameters_vary.dart';

class const GetRulesetRuleActionParameters({
  /// A list of additional ports that caching should be enabled on.
  required final pulumi.Input<List<int>> additionalCacheablePorts,

  /// Custom order for compression algorithms.
  required final pulumi.Input<List<GetRulesetRuleActionParametersAlgorithm>>
  algorithms,

  /// The name of a custom asset to serve as the response.
  required final pulumi.Input<String> assetName,

  /// Whether to enable Automatic HTTPS Rewrites.
  required final pulumi.Input<bool> automaticHttpsRewrites,

  /// Which file extensions to minify automatically.
  required final pulumi.Input<GetRulesetRuleActionParametersAutominify>
  autominify,

  /// Whether to enable Browser Integrity Check (BIC).
  required final pulumi.Input<bool> bic,

  /// How long client browsers should cache the response. Cloudflare cache purge will not purge content cached on client browsers, so high browser TTLs may lead to stale content.
  required final pulumi.Input<GetRulesetRuleActionParametersBrowserTtl>
  browserTtl,

  /// Whether the request's response from the origin is eligible for caching. Caching itself will still depend on the cache control header and your other caching configurations.
  required final pulumi.Input<bool> cache,

  /// Which components of the request are included in or excluded from the cache key Cloudflare uses to store the response in cache.
  required final pulumi.Input<GetRulesetRuleActionParametersCacheKey> cacheKey,

  /// Settings to determine whether the request's response from origin is eligible for Cache Reserve (requires a Cache Reserve add-on plan).
  required final pulumi.Input<GetRulesetRuleActionParametersCacheReserve>
  cacheReserve,

  /// The response content.
  required final pulumi.Input<String> content,

  /// Whether to enable content conversion (e.g., HTML to Markdown).
  required final pulumi.Input<bool> contentConverter,

  /// The content type header to set with the error response.
  /// Available values: "application/json", "text/html", "text/plain", "text/xml".
  required final pulumi.Input<String> contentType,

  /// The cookie fields to log.
  required final pulumi.Input<List<GetRulesetRuleActionParametersCookieField>>
  cookieFields,

  /// Whether to disable Cloudflare Apps.
  required final pulumi.Input<bool> disableApps,

  /// Whether to disable Real User Monitoring (RUM).
  required final pulumi.Input<bool> disableRum,

  /// Whether to disable Zaraz.
  required final pulumi.Input<bool> disableZaraz,

  /// How long the Cloudflare edge network should cache the response.
  required final pulumi.Input<GetRulesetRuleActionParametersEdgeTtl> edgeTtl,

  /// Whether to enable Email Obfuscation.
  required final pulumi.Input<bool> emailObfuscation,

  /// An expression to generate cache tags for set*cache*tags action.
  required final pulumi.Input<String> expression,

  /// Whether to enable Cloudflare Fonts.
  required final pulumi.Input<bool> fonts,

  /// A redirect based on a bulk list lookup.
  required final pulumi.Input<GetRulesetRuleActionParametersFromList> fromList,

  /// A redirect based on the request properties.
  required final pulumi.Input<GetRulesetRuleActionParametersFromValue>
  fromValue,

  /// A map of headers to rewrite.
  required final pulumi.Input<
    Map<String, GetRulesetRuleActionParametersHeaders>
  >
  headers,

  /// A value to rewrite the HTTP host header to.
  required final pulumi.Input<String> hostHeader,

  /// Whether to enable Hotlink Protection.
  required final pulumi.Input<bool> hotlinkProtection,

  /// The ID of the ruleset to execute.
  required final pulumi.Input<String> id,

  /// Set the immutable cache control directive.
  required final pulumi.Input<GetRulesetRuleActionParametersImmutable>
  immutable,

  /// A delta to change the score by, which can be either positive or negative.
  required final pulumi.Input<int> increment,

  /// The configuration to use for matched data logging.
  required final pulumi.Input<GetRulesetRuleActionParametersMatchedData>
  matchedData,

  /// Set the max-age cache control directive.
  required final pulumi.Input<GetRulesetRuleActionParametersMaxAge> maxAge,

  /// Whether to enable Mirage.
  required final pulumi.Input<bool> mirage,

  /// Set the must-revalidate cache control directive.
  required final pulumi.Input<GetRulesetRuleActionParametersMustRevalidate>
  mustRevalidate,

  /// Set the must-understand cache control directive.
  required final pulumi.Input<GetRulesetRuleActionParametersMustUnderstand>
  mustUnderstand,

  /// Set the no-cache cache control directive.
  required final pulumi.Input<GetRulesetRuleActionParametersNoCache> noCache,

  /// Set the no-store cache control directive.
  required final pulumi.Input<GetRulesetRuleActionParametersNoStore> noStore,

  /// Set the no-transform cache control directive.
  required final pulumi.Input<GetRulesetRuleActionParametersNoTransform>
  noTransform,

  /// The operation to perform for set*cache*tags action.
  /// Available values: "set", "add", "remove".
  required final pulumi.Input<String> operation,

  /// Whether to enable Opportunistic Encryption.
  required final pulumi.Input<bool> opportunisticEncryption,

  /// An origin to route to.
  required final pulumi.Input<GetRulesetRuleActionParametersOrigin> origin,

  /// Whether Cloudflare will aim to strictly adhere to RFC 7234.
  required final pulumi.Input<bool> originCacheControl,

  /// Whether to generate Cloudflare error pages for issues from the origin server.
  required final pulumi.Input<bool> originErrorPagePassthru,

  /// Controls whether Cloudflare fetches a large asset from the origin as a series of range requests instead of one whole-body request.
  required final pulumi.Input<GetRulesetRuleActionParametersOriginRangeRequests>
  originRangeRequests,

  /// A set of overrides to apply to the target ruleset.
  required final pulumi.Input<GetRulesetRuleActionParametersOverrides>
  overrides,

  /// A list of phases to skip the execution of. This option is incompatible with the rulesets option.
  /// Available values: "ddos*l4", "ddos*l7", "http*config*settings", "http*custom*errors", "http*log*custom*fields", "http*ratelimit", "http*request*cache*settings", "http*request*dynamic*redirect", "http*request*firewall*custom", "http*request*firewall*managed", "http*request*late*transform", "http*request*origin", "http*request*redirect", "http*request*sanitize", "http*request*sbfm", "http*request*transform", "http*response*cache*settings", "http*response*compression", "http*response*firewall*managed", "http*response*headers*transform", "magic*transit", "magic*transit*ids*managed", "magic*transit*managed", "magic*transit*ratelimit".
  required final pulumi.Input<List<String>> phases,

  /// The Polish level to configure.
  /// Available values: "off", "lossless", "lossy", "webp".
  required final pulumi.Input<String> polish,

  /// Set the private cache control directive.
  required final pulumi.Input<GetRulesetRuleActionParametersPrivate> private,

  /// A list of legacy security products to skip the execution of.
  /// Available values: "bic", "hot", "rateLimit", "securityLevel", "uaBlock", "waf", "zoneLockdown".
  required final pulumi.Input<List<String>> products,

  /// Set the proxy-revalidate cache control directive.
  required final pulumi.Input<GetRulesetRuleActionParametersProxyRevalidate>
  proxyRevalidate,

  /// Set the public cache control directive.
  required final pulumi.Input<GetRulesetRuleActionParametersPublic> public,

  /// The raw response fields to log.
  required final pulumi.Input<
    List<GetRulesetRuleActionParametersRawResponseField>
  >
  rawResponseFields,

  /// A timeout value between two successive read operations to use for your origin server. Historically, the timeout value between two read options from Cloudflare to an origin server is 100 seconds. If you are attempting to reduce HTTP 524 errors because of timeouts from an origin server, try increasing this timeout value.
  required final pulumi.Input<int> readTimeout,

  /// Whether to redirect verified AI training crawlers to canonical URLs.
  required final pulumi.Input<bool> redirectsForAiTraining,

  /// The request body buffering mode to configure.
  /// Available values: "none", "standard", "full".
  required final pulumi.Input<String> requestBodyBuffering,

  /// The raw request fields to log.
  required final pulumi.Input<List<GetRulesetRuleActionParametersRequestField>>
  requestFields,

  /// Whether Cloudflare should respect strong ETag (entity tag) headers. If false, Cloudflare converts strong ETag headers to weak ETag headers.
  required final pulumi.Input<bool> respectStrongEtags,

  /// The response to show when the block is applied.
  required final pulumi.Input<GetRulesetRuleActionParametersResponse> response,

  /// The response body buffering mode to configure.
  /// Available values: "none", "standard".
  required final pulumi.Input<String> responseBodyBuffering,

  /// The transformed response fields to log.
  required final pulumi.Input<List<GetRulesetRuleActionParametersResponseField>>
  responseFields,

  /// Whether to enable Rocket Loader.
  required final pulumi.Input<bool> rocketLoader,

  /// A mapping of ruleset IDs to a list of rule IDs in that ruleset to skip the execution of. This option is incompatible with the ruleset option.
  required final pulumi.Input<Map<String, List<String>>> rules,

  /// A ruleset to skip the execution of. This option is incompatible with the rulesets option.
  /// Available values: "current".
  required final pulumi.Input<String> ruleset,

  /// A list of ruleset IDs to skip the execution of. This option is incompatible with the ruleset and phases options.
  required final pulumi.Input<List<String>> rulesets,

  /// Set the s-maxage cache control directive.
  required final pulumi.Input<GetRulesetRuleActionParametersSMaxage> sMaxage,

  /// The Security Level to configure.
  /// Available values: "off", "essentially*off", "low", "medium", "high", "under*attack".
  required final pulumi.Input<String> securityLevel,

  /// When to serve stale content from cache.
  required final pulumi.Input<GetRulesetRuleActionParametersServeStale>
  serveStale,

  /// Whether to enable Server-Side Excludes.
  required final pulumi.Input<bool> serverSideExcludes,

  /// A Server Name Indication (SNI) override.
  required final pulumi.Input<GetRulesetRuleActionParametersSni> sni,

  /// The SSL level to configure.
  /// Available values: "off", "flexible", "full", "strict", "originPull".
  required final pulumi.Input<String> ssl,

  /// Set the stale-if-error cache control directive.
  required final pulumi.Input<GetRulesetRuleActionParametersStaleIfError>
  staleIfError,

  /// Set the stale-while-revalidate cache control directive.
  required final pulumi.Input<
    GetRulesetRuleActionParametersStaleWhileRevalidate
  >
  staleWhileRevalidate,

  /// The status code to use for the error.
  required final pulumi.Input<int> statusCode,

  /// Whether to strip the ETag header from the response.
  required final pulumi.Input<bool> stripEtags,

  /// Whether to strip the Last-Modified header from the response.
  required final pulumi.Input<bool> stripLastModified,

  /// Whether to strip the Set-Cookie header from the response.
  required final pulumi.Input<bool> stripSetCookie,

  /// Whether to enable Signed Exchanges (SXG).
  required final pulumi.Input<bool> sxg,

  /// The transformed request fields to log.
  required final pulumi.Input<
    List<GetRulesetRuleActionParametersTransformedRequestField>
  >
  transformedRequestFields,

  /// A URI rewrite.
  required final pulumi.Input<GetRulesetRuleActionParametersUri> uri,

  /// The cache tag values for set*cache*tags action.
  required final pulumi.Input<List<String>> values,

  /// Controls how cached responses vary based on request headers. `default` is required and applies to any Vary response header that does not have a per-header override.
  required final pulumi.Input<GetRulesetRuleActionParametersVary> vary,

  /// Whether to serve the WebMCP bridge script, which exposes the page's tools to browser AI agents.
  required final pulumi.Input<bool> webmcpEnabled,

  /// Bundled WebMCP tool packs to activate for matching requests. An empty list disables all packs. Omitting this parameter leaves the pack selection unchanged. Does not enable the WebMCP bridge itself.
  required final pulumi.Input<List<String>> webmcpPacks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalCacheablePorts': additionalCacheablePorts,
      'algorithms':
          pulumi.Input.mapInputValue<
            List<GetRulesetRuleActionParametersAlgorithm>,
            List<Map<String, dynamic>>
          >(
            algorithms,
            (value) =>
                pulumi.Input.encodeList<
                  GetRulesetRuleActionParametersAlgorithm,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'assetName': assetName,
      'automaticHttpsRewrites': automaticHttpsRewrites,
      'autominify':
          pulumi.Input.mapInputValue<
            GetRulesetRuleActionParametersAutominify,
            Map<String, dynamic>
          >(autominify, (value) => value.toMap()),
      'bic': bic,
      'browserTtl':
          pulumi.Input.mapInputValue<
            GetRulesetRuleActionParametersBrowserTtl,
            Map<String, dynamic>
          >(browserTtl, (value) => value.toMap()),
      'cache': cache,
      'cacheKey':
          pulumi.Input.mapInputValue<
            GetRulesetRuleActionParametersCacheKey,
            Map<String, dynamic>
          >(cacheKey, (value) => value.toMap()),
      'cacheReserve':
          pulumi.Input.mapInputValue<
            GetRulesetRuleActionParametersCacheReserve,
            Map<String, dynamic>
          >(cacheReserve, (value) => value.toMap()),
      'content': content,
      'contentConverter': contentConverter,
      'contentType': contentType,
      'cookieFields':
          pulumi.Input.mapInputValue<
            List<GetRulesetRuleActionParametersCookieField>,
            List<Map<String, dynamic>>
          >(
            cookieFields,
            (value) =>
                pulumi.Input.encodeList<
                  GetRulesetRuleActionParametersCookieField,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'disableApps': disableApps,
      'disableRum': disableRum,
      'disableZaraz': disableZaraz,
      'edgeTtl':
          pulumi.Input.mapInputValue<
            GetRulesetRuleActionParametersEdgeTtl,
            Map<String, dynamic>
          >(edgeTtl, (value) => value.toMap()),
      'emailObfuscation': emailObfuscation,
      'expression': expression,
      'fonts': fonts,
      'fromList':
          pulumi.Input.mapInputValue<
            GetRulesetRuleActionParametersFromList,
            Map<String, dynamic>
          >(fromList, (value) => value.toMap()),
      'fromValue':
          pulumi.Input.mapInputValue<
            GetRulesetRuleActionParametersFromValue,
            Map<String, dynamic>
          >(fromValue, (value) => value.toMap()),
      'headers':
          pulumi.Input.mapInputValue<
            Map<String, GetRulesetRuleActionParametersHeaders>,
            Map<String, Map<String, dynamic>>
          >(
            headers,
            (value) =>
                pulumi.Input.encodeMapValues<
                  GetRulesetRuleActionParametersHeaders,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'hostHeader': hostHeader,
      'hotlinkProtection': hotlinkProtection,
      'id': id,
      'immutable':
          pulumi.Input.mapInputValue<
            GetRulesetRuleActionParametersImmutable,
            Map<String, dynamic>
          >(immutable, (value) => value.toMap()),
      'increment': increment,
      'matchedData':
          pulumi.Input.mapInputValue<
            GetRulesetRuleActionParametersMatchedData,
            Map<String, dynamic>
          >(matchedData, (value) => value.toMap()),
      'maxAge':
          pulumi.Input.mapInputValue<
            GetRulesetRuleActionParametersMaxAge,
            Map<String, dynamic>
          >(maxAge, (value) => value.toMap()),
      'mirage': mirage,
      'mustRevalidate':
          pulumi.Input.mapInputValue<
            GetRulesetRuleActionParametersMustRevalidate,
            Map<String, dynamic>
          >(mustRevalidate, (value) => value.toMap()),
      'mustUnderstand':
          pulumi.Input.mapInputValue<
            GetRulesetRuleActionParametersMustUnderstand,
            Map<String, dynamic>
          >(mustUnderstand, (value) => value.toMap()),
      'noCache':
          pulumi.Input.mapInputValue<
            GetRulesetRuleActionParametersNoCache,
            Map<String, dynamic>
          >(noCache, (value) => value.toMap()),
      'noStore':
          pulumi.Input.mapInputValue<
            GetRulesetRuleActionParametersNoStore,
            Map<String, dynamic>
          >(noStore, (value) => value.toMap()),
      'noTransform':
          pulumi.Input.mapInputValue<
            GetRulesetRuleActionParametersNoTransform,
            Map<String, dynamic>
          >(noTransform, (value) => value.toMap()),
      'operation': operation,
      'opportunisticEncryption': opportunisticEncryption,
      'origin':
          pulumi.Input.mapInputValue<
            GetRulesetRuleActionParametersOrigin,
            Map<String, dynamic>
          >(origin, (value) => value.toMap()),
      'originCacheControl': originCacheControl,
      'originErrorPagePassthru': originErrorPagePassthru,
      'originRangeRequests':
          pulumi.Input.mapInputValue<
            GetRulesetRuleActionParametersOriginRangeRequests,
            Map<String, dynamic>
          >(originRangeRequests, (value) => value.toMap()),
      'overrides':
          pulumi.Input.mapInputValue<
            GetRulesetRuleActionParametersOverrides,
            Map<String, dynamic>
          >(overrides, (value) => value.toMap()),
      'phases': phases,
      'polish': polish,
      'private':
          pulumi.Input.mapInputValue<
            GetRulesetRuleActionParametersPrivate,
            Map<String, dynamic>
          >(private, (value) => value.toMap()),
      'products': products,
      'proxyRevalidate':
          pulumi.Input.mapInputValue<
            GetRulesetRuleActionParametersProxyRevalidate,
            Map<String, dynamic>
          >(proxyRevalidate, (value) => value.toMap()),
      'public':
          pulumi.Input.mapInputValue<
            GetRulesetRuleActionParametersPublic,
            Map<String, dynamic>
          >(public, (value) => value.toMap()),
      'rawResponseFields':
          pulumi.Input.mapInputValue<
            List<GetRulesetRuleActionParametersRawResponseField>,
            List<Map<String, dynamic>>
          >(
            rawResponseFields,
            (value) =>
                pulumi.Input.encodeList<
                  GetRulesetRuleActionParametersRawResponseField,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'readTimeout': readTimeout,
      'redirectsForAiTraining': redirectsForAiTraining,
      'requestBodyBuffering': requestBodyBuffering,
      'requestFields':
          pulumi.Input.mapInputValue<
            List<GetRulesetRuleActionParametersRequestField>,
            List<Map<String, dynamic>>
          >(
            requestFields,
            (value) =>
                pulumi.Input.encodeList<
                  GetRulesetRuleActionParametersRequestField,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'respectStrongEtags': respectStrongEtags,
      'response':
          pulumi.Input.mapInputValue<
            GetRulesetRuleActionParametersResponse,
            Map<String, dynamic>
          >(response, (value) => value.toMap()),
      'responseBodyBuffering': responseBodyBuffering,
      'responseFields':
          pulumi.Input.mapInputValue<
            List<GetRulesetRuleActionParametersResponseField>,
            List<Map<String, dynamic>>
          >(
            responseFields,
            (value) =>
                pulumi.Input.encodeList<
                  GetRulesetRuleActionParametersResponseField,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'rocketLoader': rocketLoader,
      'rules': rules,
      'ruleset': ruleset,
      'rulesets': rulesets,
      'sMaxage':
          pulumi.Input.mapInputValue<
            GetRulesetRuleActionParametersSMaxage,
            Map<String, dynamic>
          >(sMaxage, (value) => value.toMap()),
      'securityLevel': securityLevel,
      'serveStale':
          pulumi.Input.mapInputValue<
            GetRulesetRuleActionParametersServeStale,
            Map<String, dynamic>
          >(serveStale, (value) => value.toMap()),
      'serverSideExcludes': serverSideExcludes,
      'sni':
          pulumi.Input.mapInputValue<
            GetRulesetRuleActionParametersSni,
            Map<String, dynamic>
          >(sni, (value) => value.toMap()),
      'ssl': ssl,
      'staleIfError':
          pulumi.Input.mapInputValue<
            GetRulesetRuleActionParametersStaleIfError,
            Map<String, dynamic>
          >(staleIfError, (value) => value.toMap()),
      'staleWhileRevalidate':
          pulumi.Input.mapInputValue<
            GetRulesetRuleActionParametersStaleWhileRevalidate,
            Map<String, dynamic>
          >(staleWhileRevalidate, (value) => value.toMap()),
      'statusCode': statusCode,
      'stripEtags': stripEtags,
      'stripLastModified': stripLastModified,
      'stripSetCookie': stripSetCookie,
      'sxg': sxg,
      'transformedRequestFields':
          pulumi.Input.mapInputValue<
            List<GetRulesetRuleActionParametersTransformedRequestField>,
            List<Map<String, dynamic>>
          >(
            transformedRequestFields,
            (value) =>
                pulumi.Input.encodeList<
                  GetRulesetRuleActionParametersTransformedRequestField,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'uri':
          pulumi.Input.mapInputValue<
            GetRulesetRuleActionParametersUri,
            Map<String, dynamic>
          >(uri, (value) => value.toMap()),
      'values': values,
      'vary':
          pulumi.Input.mapInputValue<
            GetRulesetRuleActionParametersVary,
            Map<String, dynamic>
          >(vary, (value) => value.toMap()),
      'webmcpEnabled': webmcpEnabled,
      'webmcpPacks': webmcpPacks,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalCacheablePorts: pulumi.decodeInput(
        map['additionalCacheablePorts'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      algorithms: pulumi.decodeInput(
        map['algorithms'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRulesetRuleActionParametersAlgorithm.fromMap,
        ),
      ),
      assetName: pulumi.decodeInput(map['assetName'], pulumi.decodeString),
      automaticHttpsRewrites: pulumi.decodeInput(
        map['automaticHttpsRewrites'],
        pulumi.decodeBool,
      ),
      autominify: pulumi.decodeObjectInput(
        map['autominify'],
        GetRulesetRuleActionParametersAutominify.fromMap,
      ),
      bic: pulumi.decodeInput(map['bic'], pulumi.decodeBool),
      browserTtl: pulumi.decodeObjectInput(
        map['browserTtl'],
        GetRulesetRuleActionParametersBrowserTtl.fromMap,
      ),
      cache: pulumi.decodeInput(map['cache'], pulumi.decodeBool),
      cacheKey: pulumi.decodeObjectInput(
        map['cacheKey'],
        GetRulesetRuleActionParametersCacheKey.fromMap,
      ),
      cacheReserve: pulumi.decodeObjectInput(
        map['cacheReserve'],
        GetRulesetRuleActionParametersCacheReserve.fromMap,
      ),
      content: pulumi.decodeInput(map['content'], pulumi.decodeString),
      contentConverter: pulumi.decodeInput(
        map['contentConverter'],
        pulumi.decodeBool,
      ),
      contentType: pulumi.decodeInput(map['contentType'], pulumi.decodeString),
      cookieFields: pulumi.decodeInput(
        map['cookieFields'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRulesetRuleActionParametersCookieField.fromMap,
        ),
      ),
      disableApps: pulumi.decodeInput(map['disableApps'], pulumi.decodeBool),
      disableRum: pulumi.decodeInput(map['disableRum'], pulumi.decodeBool),
      disableZaraz: pulumi.decodeInput(map['disableZaraz'], pulumi.decodeBool),
      edgeTtl: pulumi.decodeObjectInput(
        map['edgeTtl'],
        GetRulesetRuleActionParametersEdgeTtl.fromMap,
      ),
      emailObfuscation: pulumi.decodeInput(
        map['emailObfuscation'],
        pulumi.decodeBool,
      ),
      expression: pulumi.decodeInput(map['expression'], pulumi.decodeString),
      fonts: pulumi.decodeInput(map['fonts'], pulumi.decodeBool),
      fromList: pulumi.decodeObjectInput(
        map['fromList'],
        GetRulesetRuleActionParametersFromList.fromMap,
      ),
      fromValue: pulumi.decodeObjectInput(
        map['fromValue'],
        GetRulesetRuleActionParametersFromValue.fromMap,
      ),
      headers: pulumi.decodeInput(
        map['headers'],
        (value) => pulumi.decodeObjectMap(
          value,
          GetRulesetRuleActionParametersHeaders.fromMap,
        ),
      ),
      hostHeader: pulumi.decodeInput(map['hostHeader'], pulumi.decodeString),
      hotlinkProtection: pulumi.decodeInput(
        map['hotlinkProtection'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      immutable: pulumi.decodeObjectInput(
        map['immutable'],
        GetRulesetRuleActionParametersImmutable.fromMap,
      ),
      increment: pulumi.decodeInput(map['increment'], pulumi.decodeInt),
      matchedData: pulumi.decodeObjectInput(
        map['matchedData'],
        GetRulesetRuleActionParametersMatchedData.fromMap,
      ),
      maxAge: pulumi.decodeObjectInput(
        map['maxAge'],
        GetRulesetRuleActionParametersMaxAge.fromMap,
      ),
      mirage: pulumi.decodeInput(map['mirage'], pulumi.decodeBool),
      mustRevalidate: pulumi.decodeObjectInput(
        map['mustRevalidate'],
        GetRulesetRuleActionParametersMustRevalidate.fromMap,
      ),
      mustUnderstand: pulumi.decodeObjectInput(
        map['mustUnderstand'],
        GetRulesetRuleActionParametersMustUnderstand.fromMap,
      ),
      noCache: pulumi.decodeObjectInput(
        map['noCache'],
        GetRulesetRuleActionParametersNoCache.fromMap,
      ),
      noStore: pulumi.decodeObjectInput(
        map['noStore'],
        GetRulesetRuleActionParametersNoStore.fromMap,
      ),
      noTransform: pulumi.decodeObjectInput(
        map['noTransform'],
        GetRulesetRuleActionParametersNoTransform.fromMap,
      ),
      operation: pulumi.decodeInput(map['operation'], pulumi.decodeString),
      opportunisticEncryption: pulumi.decodeInput(
        map['opportunisticEncryption'],
        pulumi.decodeBool,
      ),
      origin: pulumi.decodeObjectInput(
        map['origin'],
        GetRulesetRuleActionParametersOrigin.fromMap,
      ),
      originCacheControl: pulumi.decodeInput(
        map['originCacheControl'],
        pulumi.decodeBool,
      ),
      originErrorPagePassthru: pulumi.decodeInput(
        map['originErrorPagePassthru'],
        pulumi.decodeBool,
      ),
      originRangeRequests: pulumi.decodeObjectInput(
        map['originRangeRequests'],
        GetRulesetRuleActionParametersOriginRangeRequests.fromMap,
      ),
      overrides: pulumi.decodeObjectInput(
        map['overrides'],
        GetRulesetRuleActionParametersOverrides.fromMap,
      ),
      phases: pulumi.decodeInput(
        map['phases'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      polish: pulumi.decodeInput(map['polish'], pulumi.decodeString),
      private: pulumi.decodeObjectInput(
        map['private'],
        GetRulesetRuleActionParametersPrivate.fromMap,
      ),
      products: pulumi.decodeInput(
        map['products'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      proxyRevalidate: pulumi.decodeObjectInput(
        map['proxyRevalidate'],
        GetRulesetRuleActionParametersProxyRevalidate.fromMap,
      ),
      public: pulumi.decodeObjectInput(
        map['public'],
        GetRulesetRuleActionParametersPublic.fromMap,
      ),
      rawResponseFields: pulumi.decodeInput(
        map['rawResponseFields'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRulesetRuleActionParametersRawResponseField.fromMap,
        ),
      ),
      readTimeout: pulumi.decodeInput(map['readTimeout'], pulumi.decodeInt),
      redirectsForAiTraining: pulumi.decodeInput(
        map['redirectsForAiTraining'],
        pulumi.decodeBool,
      ),
      requestBodyBuffering: pulumi.decodeInput(
        map['requestBodyBuffering'],
        pulumi.decodeString,
      ),
      requestFields: pulumi.decodeInput(
        map['requestFields'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRulesetRuleActionParametersRequestField.fromMap,
        ),
      ),
      respectStrongEtags: pulumi.decodeInput(
        map['respectStrongEtags'],
        pulumi.decodeBool,
      ),
      response: pulumi.decodeObjectInput(
        map['response'],
        GetRulesetRuleActionParametersResponse.fromMap,
      ),
      responseBodyBuffering: pulumi.decodeInput(
        map['responseBodyBuffering'],
        pulumi.decodeString,
      ),
      responseFields: pulumi.decodeInput(
        map['responseFields'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRulesetRuleActionParametersResponseField.fromMap,
        ),
      ),
      rocketLoader: pulumi.decodeInput(map['rocketLoader'], pulumi.decodeBool),
      rules: pulumi.decodeInput(
        map['rules'],
        (value) => pulumi.decodeMap(
          value,
          (value) => pulumi.decodeList(value, pulumi.decodeString),
        ),
      ),
      ruleset: pulumi.decodeInput(map['ruleset'], pulumi.decodeString),
      rulesets: pulumi.decodeInput(
        map['rulesets'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sMaxage: pulumi.decodeObjectInput(
        map['sMaxage'],
        GetRulesetRuleActionParametersSMaxage.fromMap,
      ),
      securityLevel: pulumi.decodeInput(
        map['securityLevel'],
        pulumi.decodeString,
      ),
      serveStale: pulumi.decodeObjectInput(
        map['serveStale'],
        GetRulesetRuleActionParametersServeStale.fromMap,
      ),
      serverSideExcludes: pulumi.decodeInput(
        map['serverSideExcludes'],
        pulumi.decodeBool,
      ),
      sni: pulumi.decodeObjectInput(
        map['sni'],
        GetRulesetRuleActionParametersSni.fromMap,
      ),
      ssl: pulumi.decodeInput(map['ssl'], pulumi.decodeString),
      staleIfError: pulumi.decodeObjectInput(
        map['staleIfError'],
        GetRulesetRuleActionParametersStaleIfError.fromMap,
      ),
      staleWhileRevalidate: pulumi.decodeObjectInput(
        map['staleWhileRevalidate'],
        GetRulesetRuleActionParametersStaleWhileRevalidate.fromMap,
      ),
      statusCode: pulumi.decodeInput(map['statusCode'], pulumi.decodeInt),
      stripEtags: pulumi.decodeInput(map['stripEtags'], pulumi.decodeBool),
      stripLastModified: pulumi.decodeInput(
        map['stripLastModified'],
        pulumi.decodeBool,
      ),
      stripSetCookie: pulumi.decodeInput(
        map['stripSetCookie'],
        pulumi.decodeBool,
      ),
      sxg: pulumi.decodeInput(map['sxg'], pulumi.decodeBool),
      transformedRequestFields: pulumi.decodeInput(
        map['transformedRequestFields'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRulesetRuleActionParametersTransformedRequestField.fromMap,
        ),
      ),
      uri: pulumi.decodeObjectInput(
        map['uri'],
        GetRulesetRuleActionParametersUri.fromMap,
      ),
      values: pulumi.decodeInput(
        map['values'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      vary: pulumi.decodeObjectInput(
        map['vary'],
        GetRulesetRuleActionParametersVary.fromMap,
      ),
      webmcpEnabled: pulumi.decodeInput(
        map['webmcpEnabled'],
        pulumi.decodeBool,
      ),
      webmcpPacks: pulumi.decodeInput(
        map['webmcpPacks'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
