// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ruleset_rule_action_parameters_algorithm.dart';
import 'ruleset_rule_action_parameters_autominify.dart';
import 'ruleset_rule_action_parameters_browser_ttl.dart';
import 'ruleset_rule_action_parameters_cache_key.dart';
import 'ruleset_rule_action_parameters_cache_reserve.dart';
import 'ruleset_rule_action_parameters_cookie_field.dart';
import 'ruleset_rule_action_parameters_edge_ttl.dart';
import 'ruleset_rule_action_parameters_from_list.dart';
import 'ruleset_rule_action_parameters_from_value.dart';
import 'ruleset_rule_action_parameters_headers.dart';
import 'ruleset_rule_action_parameters_immutable.dart';
import 'ruleset_rule_action_parameters_matched_data.dart';
import 'ruleset_rule_action_parameters_max_age.dart';
import 'ruleset_rule_action_parameters_must_revalidate.dart';
import 'ruleset_rule_action_parameters_must_understand.dart';
import 'ruleset_rule_action_parameters_no_cache.dart';
import 'ruleset_rule_action_parameters_no_store.dart';
import 'ruleset_rule_action_parameters_no_transform.dart';
import 'ruleset_rule_action_parameters_origin.dart';
import 'ruleset_rule_action_parameters_origin_range_requests.dart';
import 'ruleset_rule_action_parameters_overrides.dart';
import 'ruleset_rule_action_parameters_private.dart';
import 'ruleset_rule_action_parameters_proxy_revalidate.dart';
import 'ruleset_rule_action_parameters_public.dart';
import 'ruleset_rule_action_parameters_raw_response_field.dart';
import 'ruleset_rule_action_parameters_request_field.dart';
import 'ruleset_rule_action_parameters_response.dart';
import 'ruleset_rule_action_parameters_response_field.dart';
import 'ruleset_rule_action_parameters_serve_stale.dart';
import 'ruleset_rule_action_parameters_smaxage.dart';
import 'ruleset_rule_action_parameters_sni.dart';
import 'ruleset_rule_action_parameters_stale_if_error.dart';
import 'ruleset_rule_action_parameters_stale_while_revalidate.dart';
import 'ruleset_rule_action_parameters_transformed_request_field.dart';
import 'ruleset_rule_action_parameters_uri.dart';
import 'ruleset_rule_action_parameters_vary.dart';

class const RulesetRuleActionParameters({
  /// A list of additional ports that caching should be enabled on.
  final pulumi.Input<List<int>?>? additionalCacheablePorts,

  /// Custom order for compression algorithms.
  final pulumi.Input<List<RulesetRuleActionParametersAlgorithm>?>? algorithms,

  /// The name of a custom asset to serve as the response.
  final pulumi.Input<String?>? assetName,

  /// Whether to enable Automatic HTTPS Rewrites.
  final pulumi.Input<bool?>? automaticHttpsRewrites,

  /// Which file extensions to minify automatically.
  final pulumi.Input<RulesetRuleActionParametersAutominify?>? autominify,

  /// Whether to enable Browser Integrity Check (BIC).
  final pulumi.Input<bool?>? bic,

  /// How long client browsers should cache the response. Cloudflare cache purge will not purge content cached on client browsers, so high browser TTLs may lead to stale content.
  final pulumi.Input<RulesetRuleActionParametersBrowserTtl?>? browserTtl,

  /// Whether the request's response from the origin is eligible for caching. Caching itself will still depend on the cache control header and your other caching configurations.
  final pulumi.Input<bool?>? cache,

  /// Which components of the request are included in or excluded from the cache key Cloudflare uses to store the response in cache.
  final pulumi.Input<RulesetRuleActionParametersCacheKey?>? cacheKey,

  /// Settings to determine whether the request's response from origin is eligible for Cache Reserve (requires a Cache Reserve add-on plan).
  final pulumi.Input<RulesetRuleActionParametersCacheReserve?>? cacheReserve,

  /// The response content.
  final pulumi.Input<String?>? content,

  /// Whether to enable content conversion (e.g., HTML to Markdown).
  final pulumi.Input<bool?>? contentConverter,

  /// The content type header to set with the error response.
  /// Available values: "application/json", "text/html", "text/plain", "text/xml".
  final pulumi.Input<String?>? contentType,

  /// The cookie fields to log.
  final pulumi.Input<List<RulesetRuleActionParametersCookieField>?>?
  cookieFields,

  /// Whether to disable Cloudflare Apps.
  final pulumi.Input<bool?>? disableApps,

  /// Whether to disable Real User Monitoring (RUM).
  final pulumi.Input<bool?>? disableRum,

  /// Whether to disable Zaraz.
  final pulumi.Input<bool?>? disableZaraz,

  /// How long the Cloudflare edge network should cache the response.
  final pulumi.Input<RulesetRuleActionParametersEdgeTtl?>? edgeTtl,

  /// Whether to enable Email Obfuscation.
  final pulumi.Input<bool?>? emailObfuscation,

  /// An expression to generate cache tags for set*cache*tags action.
  final pulumi.Input<String?>? expression,

  /// Whether to enable Cloudflare Fonts.
  final pulumi.Input<bool?>? fonts,

  /// A redirect based on a bulk list lookup.
  final pulumi.Input<RulesetRuleActionParametersFromList?>? fromList,

  /// A redirect based on the request properties.
  final pulumi.Input<RulesetRuleActionParametersFromValue?>? fromValue,

  /// A map of headers to rewrite.
  final pulumi.Input<Map<String, RulesetRuleActionParametersHeaders>?>? headers,

  /// A value to rewrite the HTTP host header to.
  final pulumi.Input<String?>? hostHeader,

  /// Whether to enable Hotlink Protection.
  final pulumi.Input<bool?>? hotlinkProtection,

  /// The ID of the ruleset to execute.
  final pulumi.Input<String?>? id,

  /// Set the immutable cache control directive.
  final pulumi.Input<RulesetRuleActionParametersImmutable?>? immutable,

  /// A delta to change the score by, which can be either positive or negative.
  final pulumi.Input<int?>? increment,

  /// The configuration to use for matched data logging.
  final pulumi.Input<RulesetRuleActionParametersMatchedData?>? matchedData,

  /// Set the max-age cache control directive.
  final pulumi.Input<RulesetRuleActionParametersMaxAge?>? maxAge,

  /// Whether to enable Mirage.
  final pulumi.Input<bool?>? mirage,

  /// Set the must-revalidate cache control directive.
  final pulumi.Input<RulesetRuleActionParametersMustRevalidate?>?
  mustRevalidate,

  /// Set the must-understand cache control directive.
  final pulumi.Input<RulesetRuleActionParametersMustUnderstand?>?
  mustUnderstand,

  /// Set the no-cache cache control directive.
  final pulumi.Input<RulesetRuleActionParametersNoCache?>? noCache,

  /// Set the no-store cache control directive.
  final pulumi.Input<RulesetRuleActionParametersNoStore?>? noStore,

  /// Set the no-transform cache control directive.
  final pulumi.Input<RulesetRuleActionParametersNoTransform?>? noTransform,

  /// The operation to perform for set*cache*tags action.
  /// Available values: "set", "add", "remove".
  final pulumi.Input<String?>? operation,

  /// Whether to enable Opportunistic Encryption.
  final pulumi.Input<bool?>? opportunisticEncryption,

  /// An origin to route to.
  final pulumi.Input<RulesetRuleActionParametersOrigin?>? origin,

  /// Whether Cloudflare will aim to strictly adhere to RFC 7234.
  final pulumi.Input<bool?>? originCacheControl,

  /// Whether to generate Cloudflare error pages for issues from the origin server.
  final pulumi.Input<bool?>? originErrorPagePassthru,

  /// Controls whether Cloudflare fetches a large asset from the origin as a series of range requests instead of one whole-body request.
  final pulumi.Input<RulesetRuleActionParametersOriginRangeRequests?>?
  originRangeRequests,

  /// A set of overrides to apply to the target ruleset.
  final pulumi.Input<RulesetRuleActionParametersOverrides?>? overrides,

  /// A list of phases to skip the execution of. This option is incompatible with the rulesets option.
  /// Available values: "ddos*l4", "ddos*l7", "http*config*settings", "http*custom*errors", "http*log*custom*fields", "http*ratelimit", "http*request*cache*settings", "http*request*dynamic*redirect", "http*request*firewall*custom", "http*request*firewall*managed", "http*request*late*transform", "http*request*origin", "http*request*redirect", "http*request*sanitize", "http*request*sbfm", "http*request*transform", "http*response*cache*settings", "http*response*compression", "http*response*firewall*managed", "http*response*headers*transform", "magic*transit", "magic*transit*ids*managed", "magic*transit*managed", "magic*transit*ratelimit".
  final pulumi.Input<List<String>?>? phases,

  /// The Polish level to configure.
  /// Available values: "off", "lossless", "lossy", "webp".
  final pulumi.Input<String?>? polish,

  /// Set the private cache control directive.
  final pulumi.Input<RulesetRuleActionParametersPrivate?>? private,

  /// A list of legacy security products to skip the execution of.
  /// Available values: "bic", "hot", "rateLimit", "securityLevel", "uaBlock", "waf", "zoneLockdown".
  final pulumi.Input<List<String>?>? products,

  /// Set the proxy-revalidate cache control directive.
  final pulumi.Input<RulesetRuleActionParametersProxyRevalidate?>?
  proxyRevalidate,

  /// Set the public cache control directive.
  final pulumi.Input<RulesetRuleActionParametersPublic?>? public,

  /// The raw response fields to log.
  final pulumi.Input<List<RulesetRuleActionParametersRawResponseField>?>?
  rawResponseFields,

  /// A timeout value between two successive read operations to use for your origin server. Historically, the timeout value between two read options from Cloudflare to an origin server is 100 seconds. If you are attempting to reduce HTTP 524 errors because of timeouts from an origin server, try increasing this timeout value.
  final pulumi.Input<int?>? readTimeout,

  /// Whether to redirect verified AI training crawlers to canonical URLs.
  final pulumi.Input<bool?>? redirectsForAiTraining,

  /// The request body buffering mode to configure.
  /// Available values: "none", "standard", "full".
  final pulumi.Input<String?>? requestBodyBuffering,

  /// The raw request fields to log.
  final pulumi.Input<List<RulesetRuleActionParametersRequestField>?>?
  requestFields,

  /// Whether Cloudflare should respect strong ETag (entity tag) headers. If false, Cloudflare converts strong ETag headers to weak ETag headers.
  final pulumi.Input<bool?>? respectStrongEtags,

  /// The response to show when the block is applied.
  final pulumi.Input<RulesetRuleActionParametersResponse?>? response,

  /// The response body buffering mode to configure.
  /// Available values: "none", "standard".
  final pulumi.Input<String?>? responseBodyBuffering,

  /// The transformed response fields to log.
  final pulumi.Input<List<RulesetRuleActionParametersResponseField>?>?
  responseFields,

  /// Whether to enable Rocket Loader.
  final pulumi.Input<bool?>? rocketLoader,

  /// A mapping of ruleset IDs to a list of rule IDs in that ruleset to skip the execution of. This option is incompatible with the ruleset option.
  final pulumi.Input<Map<String, List<String>>?>? rules,

  /// A ruleset to skip the execution of. This option is incompatible with the rulesets option.
  /// Available values: "current".
  final pulumi.Input<String?>? ruleset,

  /// A list of ruleset IDs to skip the execution of. This option is incompatible with the ruleset and phases options.
  final pulumi.Input<List<String>?>? rulesets,

  /// Set the s-maxage cache control directive.
  final pulumi.Input<RulesetRuleActionParametersSMaxage?>? sMaxage,

  /// The Security Level to configure.
  /// Available values: "off", "essentially*off", "low", "medium", "high", "under*attack".
  final pulumi.Input<String?>? securityLevel,

  /// When to serve stale content from cache.
  final pulumi.Input<RulesetRuleActionParametersServeStale?>? serveStale,

  /// Whether to enable Server-Side Excludes.
  final pulumi.Input<bool?>? serverSideExcludes,

  /// A Server Name Indication (SNI) override.
  final pulumi.Input<RulesetRuleActionParametersSni?>? sni,

  /// The SSL level to configure.
  /// Available values: "off", "flexible", "full", "strict", "originPull".
  final pulumi.Input<String?>? ssl,

  /// Set the stale-if-error cache control directive.
  final pulumi.Input<RulesetRuleActionParametersStaleIfError?>? staleIfError,

  /// Set the stale-while-revalidate cache control directive.
  final pulumi.Input<RulesetRuleActionParametersStaleWhileRevalidate?>?
  staleWhileRevalidate,

  /// The status code to use for the error.
  final pulumi.Input<int?>? statusCode,

  /// Whether to strip the ETag header from the response.
  final pulumi.Input<bool?>? stripEtags,

  /// Whether to strip the Last-Modified header from the response.
  final pulumi.Input<bool?>? stripLastModified,

  /// Whether to strip the Set-Cookie header from the response.
  final pulumi.Input<bool?>? stripSetCookie,

  /// Whether to enable Signed Exchanges (SXG).
  final pulumi.Input<bool?>? sxg,

  /// The transformed request fields to log.
  final pulumi.Input<List<RulesetRuleActionParametersTransformedRequestField>?>?
  transformedRequestFields,

  /// A URI rewrite.
  final pulumi.Input<RulesetRuleActionParametersUri?>? uri,

  /// The cache tag values for set*cache*tags action.
  final pulumi.Input<List<String>?>? values,

  /// Controls how cached responses vary based on request headers. `default` is required and applies to any Vary response header that does not have a per-header override.
  final pulumi.Input<RulesetRuleActionParametersVary?>? vary,

  /// Whether to serve the WebMCP bridge script, which exposes the page's tools to browser AI agents.
  final pulumi.Input<bool?>? webmcpEnabled,

  /// Bundled WebMCP tool packs to activate for matching requests. An empty list disables all packs. Omitting this parameter leaves the pack selection unchanged. Does not enable the WebMCP bridge itself.
  final pulumi.Input<List<String>?>? webmcpPacks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalCacheablePorts': ?additionalCacheablePorts,
      'algorithms':
          ?pulumi.Input.mapOptionalInputValue<
            List<RulesetRuleActionParametersAlgorithm>,
            List<Map<String, dynamic>>
          >(
            algorithms,
            (value) =>
                pulumi.Input.encodeList<
                  RulesetRuleActionParametersAlgorithm,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'assetName': ?assetName,
      'automaticHttpsRewrites': ?automaticHttpsRewrites,
      'autominify':
          ?pulumi.Input.mapOptionalInputValue<
            RulesetRuleActionParametersAutominify,
            Map<String, dynamic>
          >(autominify, (value) => value.toMap()),
      'bic': ?bic,
      'browserTtl':
          ?pulumi.Input.mapOptionalInputValue<
            RulesetRuleActionParametersBrowserTtl,
            Map<String, dynamic>
          >(browserTtl, (value) => value.toMap()),
      'cache': ?cache,
      'cacheKey':
          ?pulumi.Input.mapOptionalInputValue<
            RulesetRuleActionParametersCacheKey,
            Map<String, dynamic>
          >(cacheKey, (value) => value.toMap()),
      'cacheReserve':
          ?pulumi.Input.mapOptionalInputValue<
            RulesetRuleActionParametersCacheReserve,
            Map<String, dynamic>
          >(cacheReserve, (value) => value.toMap()),
      'content': ?content,
      'contentConverter': ?contentConverter,
      'contentType': ?contentType,
      'cookieFields':
          ?pulumi.Input.mapOptionalInputValue<
            List<RulesetRuleActionParametersCookieField>,
            List<Map<String, dynamic>>
          >(
            cookieFields,
            (value) =>
                pulumi.Input.encodeList<
                  RulesetRuleActionParametersCookieField,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'disableApps': ?disableApps,
      'disableRum': ?disableRum,
      'disableZaraz': ?disableZaraz,
      'edgeTtl':
          ?pulumi.Input.mapOptionalInputValue<
            RulesetRuleActionParametersEdgeTtl,
            Map<String, dynamic>
          >(edgeTtl, (value) => value.toMap()),
      'emailObfuscation': ?emailObfuscation,
      'expression': ?expression,
      'fonts': ?fonts,
      'fromList':
          ?pulumi.Input.mapOptionalInputValue<
            RulesetRuleActionParametersFromList,
            Map<String, dynamic>
          >(fromList, (value) => value.toMap()),
      'fromValue':
          ?pulumi.Input.mapOptionalInputValue<
            RulesetRuleActionParametersFromValue,
            Map<String, dynamic>
          >(fromValue, (value) => value.toMap()),
      'headers':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, RulesetRuleActionParametersHeaders>,
            Map<String, Map<String, dynamic>>
          >(
            headers,
            (value) =>
                pulumi.Input.encodeMapValues<
                  RulesetRuleActionParametersHeaders,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'hostHeader': ?hostHeader,
      'hotlinkProtection': ?hotlinkProtection,
      'id': ?id,
      'immutable':
          ?pulumi.Input.mapOptionalInputValue<
            RulesetRuleActionParametersImmutable,
            Map<String, dynamic>
          >(immutable, (value) => value.toMap()),
      'increment': ?increment,
      'matchedData':
          ?pulumi.Input.mapOptionalInputValue<
            RulesetRuleActionParametersMatchedData,
            Map<String, dynamic>
          >(matchedData, (value) => value.toMap()),
      'maxAge':
          ?pulumi.Input.mapOptionalInputValue<
            RulesetRuleActionParametersMaxAge,
            Map<String, dynamic>
          >(maxAge, (value) => value.toMap()),
      'mirage': ?mirage,
      'mustRevalidate':
          ?pulumi.Input.mapOptionalInputValue<
            RulesetRuleActionParametersMustRevalidate,
            Map<String, dynamic>
          >(mustRevalidate, (value) => value.toMap()),
      'mustUnderstand':
          ?pulumi.Input.mapOptionalInputValue<
            RulesetRuleActionParametersMustUnderstand,
            Map<String, dynamic>
          >(mustUnderstand, (value) => value.toMap()),
      'noCache':
          ?pulumi.Input.mapOptionalInputValue<
            RulesetRuleActionParametersNoCache,
            Map<String, dynamic>
          >(noCache, (value) => value.toMap()),
      'noStore':
          ?pulumi.Input.mapOptionalInputValue<
            RulesetRuleActionParametersNoStore,
            Map<String, dynamic>
          >(noStore, (value) => value.toMap()),
      'noTransform':
          ?pulumi.Input.mapOptionalInputValue<
            RulesetRuleActionParametersNoTransform,
            Map<String, dynamic>
          >(noTransform, (value) => value.toMap()),
      'operation': ?operation,
      'opportunisticEncryption': ?opportunisticEncryption,
      'origin':
          ?pulumi.Input.mapOptionalInputValue<
            RulesetRuleActionParametersOrigin,
            Map<String, dynamic>
          >(origin, (value) => value.toMap()),
      'originCacheControl': ?originCacheControl,
      'originErrorPagePassthru': ?originErrorPagePassthru,
      'originRangeRequests':
          ?pulumi.Input.mapOptionalInputValue<
            RulesetRuleActionParametersOriginRangeRequests,
            Map<String, dynamic>
          >(originRangeRequests, (value) => value.toMap()),
      'overrides':
          ?pulumi.Input.mapOptionalInputValue<
            RulesetRuleActionParametersOverrides,
            Map<String, dynamic>
          >(overrides, (value) => value.toMap()),
      'phases': ?phases,
      'polish': ?polish,
      'private':
          ?pulumi.Input.mapOptionalInputValue<
            RulesetRuleActionParametersPrivate,
            Map<String, dynamic>
          >(private, (value) => value.toMap()),
      'products': ?products,
      'proxyRevalidate':
          ?pulumi.Input.mapOptionalInputValue<
            RulesetRuleActionParametersProxyRevalidate,
            Map<String, dynamic>
          >(proxyRevalidate, (value) => value.toMap()),
      'public':
          ?pulumi.Input.mapOptionalInputValue<
            RulesetRuleActionParametersPublic,
            Map<String, dynamic>
          >(public, (value) => value.toMap()),
      'rawResponseFields':
          ?pulumi.Input.mapOptionalInputValue<
            List<RulesetRuleActionParametersRawResponseField>,
            List<Map<String, dynamic>>
          >(
            rawResponseFields,
            (value) =>
                pulumi.Input.encodeList<
                  RulesetRuleActionParametersRawResponseField,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'readTimeout': ?readTimeout,
      'redirectsForAiTraining': ?redirectsForAiTraining,
      'requestBodyBuffering': ?requestBodyBuffering,
      'requestFields':
          ?pulumi.Input.mapOptionalInputValue<
            List<RulesetRuleActionParametersRequestField>,
            List<Map<String, dynamic>>
          >(
            requestFields,
            (value) =>
                pulumi.Input.encodeList<
                  RulesetRuleActionParametersRequestField,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'respectStrongEtags': ?respectStrongEtags,
      'response':
          ?pulumi.Input.mapOptionalInputValue<
            RulesetRuleActionParametersResponse,
            Map<String, dynamic>
          >(response, (value) => value.toMap()),
      'responseBodyBuffering': ?responseBodyBuffering,
      'responseFields':
          ?pulumi.Input.mapOptionalInputValue<
            List<RulesetRuleActionParametersResponseField>,
            List<Map<String, dynamic>>
          >(
            responseFields,
            (value) =>
                pulumi.Input.encodeList<
                  RulesetRuleActionParametersResponseField,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'rocketLoader': ?rocketLoader,
      'rules': ?rules,
      'ruleset': ?ruleset,
      'rulesets': ?rulesets,
      'sMaxage':
          ?pulumi.Input.mapOptionalInputValue<
            RulesetRuleActionParametersSMaxage,
            Map<String, dynamic>
          >(sMaxage, (value) => value.toMap()),
      'securityLevel': ?securityLevel,
      'serveStale':
          ?pulumi.Input.mapOptionalInputValue<
            RulesetRuleActionParametersServeStale,
            Map<String, dynamic>
          >(serveStale, (value) => value.toMap()),
      'serverSideExcludes': ?serverSideExcludes,
      'sni':
          ?pulumi.Input.mapOptionalInputValue<
            RulesetRuleActionParametersSni,
            Map<String, dynamic>
          >(sni, (value) => value.toMap()),
      'ssl': ?ssl,
      'staleIfError':
          ?pulumi.Input.mapOptionalInputValue<
            RulesetRuleActionParametersStaleIfError,
            Map<String, dynamic>
          >(staleIfError, (value) => value.toMap()),
      'staleWhileRevalidate':
          ?pulumi.Input.mapOptionalInputValue<
            RulesetRuleActionParametersStaleWhileRevalidate,
            Map<String, dynamic>
          >(staleWhileRevalidate, (value) => value.toMap()),
      'statusCode': ?statusCode,
      'stripEtags': ?stripEtags,
      'stripLastModified': ?stripLastModified,
      'stripSetCookie': ?stripSetCookie,
      'sxg': ?sxg,
      'transformedRequestFields':
          ?pulumi.Input.mapOptionalInputValue<
            List<RulesetRuleActionParametersTransformedRequestField>,
            List<Map<String, dynamic>>
          >(
            transformedRequestFields,
            (value) =>
                pulumi.Input.encodeList<
                  RulesetRuleActionParametersTransformedRequestField,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'uri':
          ?pulumi.Input.mapOptionalInputValue<
            RulesetRuleActionParametersUri,
            Map<String, dynamic>
          >(uri, (value) => value.toMap()),
      'values': ?values,
      'vary':
          ?pulumi.Input.mapOptionalInputValue<
            RulesetRuleActionParametersVary,
            Map<String, dynamic>
          >(vary, (value) => value.toMap()),
      'webmcpEnabled': ?webmcpEnabled,
      'webmcpPacks': ?webmcpPacks,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalCacheablePorts: pulumi.decodeOptionalInput(
        map['additionalCacheablePorts'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      algorithms: pulumi.decodeOptionalInput(
        map['algorithms'],
        (value) => pulumi.decodeObjectList(
          value,
          RulesetRuleActionParametersAlgorithm.fromMap,
        ),
      ),
      assetName: pulumi.decodeOptionalInput(
        map['assetName'],
        pulumi.decodeString,
      ),
      automaticHttpsRewrites: pulumi.decodeOptionalInput(
        map['automaticHttpsRewrites'],
        pulumi.decodeBool,
      ),
      autominify: pulumi.decodeOptionalObjectInput(
        map['autominify'],
        RulesetRuleActionParametersAutominify.fromMap,
      ),
      bic: pulumi.decodeOptionalInput(map['bic'], pulumi.decodeBool),
      browserTtl: pulumi.decodeOptionalObjectInput(
        map['browserTtl'],
        RulesetRuleActionParametersBrowserTtl.fromMap,
      ),
      cache: pulumi.decodeOptionalInput(map['cache'], pulumi.decodeBool),
      cacheKey: pulumi.decodeOptionalObjectInput(
        map['cacheKey'],
        RulesetRuleActionParametersCacheKey.fromMap,
      ),
      cacheReserve: pulumi.decodeOptionalObjectInput(
        map['cacheReserve'],
        RulesetRuleActionParametersCacheReserve.fromMap,
      ),
      content: pulumi.decodeOptionalInput(map['content'], pulumi.decodeString),
      contentConverter: pulumi.decodeOptionalInput(
        map['contentConverter'],
        pulumi.decodeBool,
      ),
      contentType: pulumi.decodeOptionalInput(
        map['contentType'],
        pulumi.decodeString,
      ),
      cookieFields: pulumi.decodeOptionalInput(
        map['cookieFields'],
        (value) => pulumi.decodeObjectList(
          value,
          RulesetRuleActionParametersCookieField.fromMap,
        ),
      ),
      disableApps: pulumi.decodeOptionalInput(
        map['disableApps'],
        pulumi.decodeBool,
      ),
      disableRum: pulumi.decodeOptionalInput(
        map['disableRum'],
        pulumi.decodeBool,
      ),
      disableZaraz: pulumi.decodeOptionalInput(
        map['disableZaraz'],
        pulumi.decodeBool,
      ),
      edgeTtl: pulumi.decodeOptionalObjectInput(
        map['edgeTtl'],
        RulesetRuleActionParametersEdgeTtl.fromMap,
      ),
      emailObfuscation: pulumi.decodeOptionalInput(
        map['emailObfuscation'],
        pulumi.decodeBool,
      ),
      expression: pulumi.decodeOptionalInput(
        map['expression'],
        pulumi.decodeString,
      ),
      fonts: pulumi.decodeOptionalInput(map['fonts'], pulumi.decodeBool),
      fromList: pulumi.decodeOptionalObjectInput(
        map['fromList'],
        RulesetRuleActionParametersFromList.fromMap,
      ),
      fromValue: pulumi.decodeOptionalObjectInput(
        map['fromValue'],
        RulesetRuleActionParametersFromValue.fromMap,
      ),
      headers: pulumi.decodeOptionalInput(
        map['headers'],
        (value) => pulumi.decodeObjectMap(
          value,
          RulesetRuleActionParametersHeaders.fromMap,
        ),
      ),
      hostHeader: pulumi.decodeOptionalInput(
        map['hostHeader'],
        pulumi.decodeString,
      ),
      hotlinkProtection: pulumi.decodeOptionalInput(
        map['hotlinkProtection'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      immutable: pulumi.decodeOptionalObjectInput(
        map['immutable'],
        RulesetRuleActionParametersImmutable.fromMap,
      ),
      increment: pulumi.decodeOptionalInput(map['increment'], pulumi.decodeInt),
      matchedData: pulumi.decodeOptionalObjectInput(
        map['matchedData'],
        RulesetRuleActionParametersMatchedData.fromMap,
      ),
      maxAge: pulumi.decodeOptionalObjectInput(
        map['maxAge'],
        RulesetRuleActionParametersMaxAge.fromMap,
      ),
      mirage: pulumi.decodeOptionalInput(map['mirage'], pulumi.decodeBool),
      mustRevalidate: pulumi.decodeOptionalObjectInput(
        map['mustRevalidate'],
        RulesetRuleActionParametersMustRevalidate.fromMap,
      ),
      mustUnderstand: pulumi.decodeOptionalObjectInput(
        map['mustUnderstand'],
        RulesetRuleActionParametersMustUnderstand.fromMap,
      ),
      noCache: pulumi.decodeOptionalObjectInput(
        map['noCache'],
        RulesetRuleActionParametersNoCache.fromMap,
      ),
      noStore: pulumi.decodeOptionalObjectInput(
        map['noStore'],
        RulesetRuleActionParametersNoStore.fromMap,
      ),
      noTransform: pulumi.decodeOptionalObjectInput(
        map['noTransform'],
        RulesetRuleActionParametersNoTransform.fromMap,
      ),
      operation: pulumi.decodeOptionalInput(
        map['operation'],
        pulumi.decodeString,
      ),
      opportunisticEncryption: pulumi.decodeOptionalInput(
        map['opportunisticEncryption'],
        pulumi.decodeBool,
      ),
      origin: pulumi.decodeOptionalObjectInput(
        map['origin'],
        RulesetRuleActionParametersOrigin.fromMap,
      ),
      originCacheControl: pulumi.decodeOptionalInput(
        map['originCacheControl'],
        pulumi.decodeBool,
      ),
      originErrorPagePassthru: pulumi.decodeOptionalInput(
        map['originErrorPagePassthru'],
        pulumi.decodeBool,
      ),
      originRangeRequests: pulumi.decodeOptionalObjectInput(
        map['originRangeRequests'],
        RulesetRuleActionParametersOriginRangeRequests.fromMap,
      ),
      overrides: pulumi.decodeOptionalObjectInput(
        map['overrides'],
        RulesetRuleActionParametersOverrides.fromMap,
      ),
      phases: pulumi.decodeOptionalInput(
        map['phases'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      polish: pulumi.decodeOptionalInput(map['polish'], pulumi.decodeString),
      private: pulumi.decodeOptionalObjectInput(
        map['private'],
        RulesetRuleActionParametersPrivate.fromMap,
      ),
      products: pulumi.decodeOptionalInput(
        map['products'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      proxyRevalidate: pulumi.decodeOptionalObjectInput(
        map['proxyRevalidate'],
        RulesetRuleActionParametersProxyRevalidate.fromMap,
      ),
      public: pulumi.decodeOptionalObjectInput(
        map['public'],
        RulesetRuleActionParametersPublic.fromMap,
      ),
      rawResponseFields: pulumi.decodeOptionalInput(
        map['rawResponseFields'],
        (value) => pulumi.decodeObjectList(
          value,
          RulesetRuleActionParametersRawResponseField.fromMap,
        ),
      ),
      readTimeout: pulumi.decodeOptionalInput(
        map['readTimeout'],
        pulumi.decodeInt,
      ),
      redirectsForAiTraining: pulumi.decodeOptionalInput(
        map['redirectsForAiTraining'],
        pulumi.decodeBool,
      ),
      requestBodyBuffering: pulumi.decodeOptionalInput(
        map['requestBodyBuffering'],
        pulumi.decodeString,
      ),
      requestFields: pulumi.decodeOptionalInput(
        map['requestFields'],
        (value) => pulumi.decodeObjectList(
          value,
          RulesetRuleActionParametersRequestField.fromMap,
        ),
      ),
      respectStrongEtags: pulumi.decodeOptionalInput(
        map['respectStrongEtags'],
        pulumi.decodeBool,
      ),
      response: pulumi.decodeOptionalObjectInput(
        map['response'],
        RulesetRuleActionParametersResponse.fromMap,
      ),
      responseBodyBuffering: pulumi.decodeOptionalInput(
        map['responseBodyBuffering'],
        pulumi.decodeString,
      ),
      responseFields: pulumi.decodeOptionalInput(
        map['responseFields'],
        (value) => pulumi.decodeObjectList(
          value,
          RulesetRuleActionParametersResponseField.fromMap,
        ),
      ),
      rocketLoader: pulumi.decodeOptionalInput(
        map['rocketLoader'],
        pulumi.decodeBool,
      ),
      rules: pulumi.decodeOptionalInput(
        map['rules'],
        (value) => pulumi.decodeMap(
          value,
          (value) => pulumi.decodeList(value, pulumi.decodeString),
        ),
      ),
      ruleset: pulumi.decodeOptionalInput(map['ruleset'], pulumi.decodeString),
      rulesets: pulumi.decodeOptionalInput(
        map['rulesets'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sMaxage: pulumi.decodeOptionalObjectInput(
        map['sMaxage'],
        RulesetRuleActionParametersSMaxage.fromMap,
      ),
      securityLevel: pulumi.decodeOptionalInput(
        map['securityLevel'],
        pulumi.decodeString,
      ),
      serveStale: pulumi.decodeOptionalObjectInput(
        map['serveStale'],
        RulesetRuleActionParametersServeStale.fromMap,
      ),
      serverSideExcludes: pulumi.decodeOptionalInput(
        map['serverSideExcludes'],
        pulumi.decodeBool,
      ),
      sni: pulumi.decodeOptionalObjectInput(
        map['sni'],
        RulesetRuleActionParametersSni.fromMap,
      ),
      ssl: pulumi.decodeOptionalInput(map['ssl'], pulumi.decodeString),
      staleIfError: pulumi.decodeOptionalObjectInput(
        map['staleIfError'],
        RulesetRuleActionParametersStaleIfError.fromMap,
      ),
      staleWhileRevalidate: pulumi.decodeOptionalObjectInput(
        map['staleWhileRevalidate'],
        RulesetRuleActionParametersStaleWhileRevalidate.fromMap,
      ),
      statusCode: pulumi.decodeOptionalInput(
        map['statusCode'],
        pulumi.decodeInt,
      ),
      stripEtags: pulumi.decodeOptionalInput(
        map['stripEtags'],
        pulumi.decodeBool,
      ),
      stripLastModified: pulumi.decodeOptionalInput(
        map['stripLastModified'],
        pulumi.decodeBool,
      ),
      stripSetCookie: pulumi.decodeOptionalInput(
        map['stripSetCookie'],
        pulumi.decodeBool,
      ),
      sxg: pulumi.decodeOptionalInput(map['sxg'], pulumi.decodeBool),
      transformedRequestFields: pulumi.decodeOptionalInput(
        map['transformedRequestFields'],
        (value) => pulumi.decodeObjectList(
          value,
          RulesetRuleActionParametersTransformedRequestField.fromMap,
        ),
      ),
      uri: pulumi.decodeOptionalObjectInput(
        map['uri'],
        RulesetRuleActionParametersUri.fromMap,
      ),
      values: pulumi.decodeOptionalInput(
        map['values'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      vary: pulumi.decodeOptionalObjectInput(
        map['vary'],
        RulesetRuleActionParametersVary.fromMap,
      ),
      webmcpEnabled: pulumi.decodeOptionalInput(
        map['webmcpEnabled'],
        pulumi.decodeBool,
      ),
      webmcpPacks: pulumi.decodeOptionalInput(
        map['webmcpPacks'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
