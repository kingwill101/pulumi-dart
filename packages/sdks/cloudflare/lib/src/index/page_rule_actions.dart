// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'page_rule_actions_cache_key_fields.dart';
import 'page_rule_actions_forwarding_url.dart';

class const PageRuleActions({
  final pulumi.Input<bool?>? alwaysUseHttps,
  final pulumi.Input<String?>? automaticHttpsRewrites,
  final pulumi.Input<int?>? browserCacheTtl,
  final pulumi.Input<String?>? browserCheck,
  final pulumi.Input<String?>? bypassCacheOnCookie,
  final pulumi.Input<String?>? cacheByDeviceType,
  final pulumi.Input<String?>? cacheDeceptionArmor,
  final pulumi.Input<PageRuleActionsCacheKeyFields?>? cacheKeyFields,
  final pulumi.Input<String?>? cacheLevel,
  final pulumi.Input<String?>? cacheOnCookie,
  final pulumi.Input<Map<String, String>?>? cacheTtlByStatus,
  final pulumi.Input<bool?>? disableApps,
  final pulumi.Input<bool?>? disablePerformance,
  final pulumi.Input<bool?>? disableSecurity,
  final pulumi.Input<bool?>? disableZaraz,
  final pulumi.Input<int?>? edgeCacheTtl,
  final pulumi.Input<String?>? emailObfuscation,
  final pulumi.Input<String?>? explicitCacheControl,
  final pulumi.Input<PageRuleActionsForwardingUrl?>? forwardingUrl,
  final pulumi.Input<String?>? hostHeaderOverride,
  final pulumi.Input<String?>? ipGeolocation,
  final pulumi.Input<String?>? mirage,
  final pulumi.Input<String?>? opportunisticEncryption,
  final pulumi.Input<String?>? originErrorPagePassThru,
  final pulumi.Input<String?>? polish,
  final pulumi.Input<String?>? resolveOverride,
  final pulumi.Input<String?>? respectStrongEtag,
  final pulumi.Input<String?>? responseBuffering,
  final pulumi.Input<String?>? rocketLoader,
  final pulumi.Input<String?>? securityLevel,
  final pulumi.Input<String?>? sortQueryStringForCache,
  final pulumi.Input<String?>? ssl,
  final pulumi.Input<String?>? trueClientIpHeader,
  final pulumi.Input<String?>? waf,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alwaysUseHttps': ?alwaysUseHttps,
      'automaticHttpsRewrites': ?automaticHttpsRewrites,
      'browserCacheTtl': ?browserCacheTtl,
      'browserCheck': ?browserCheck,
      'bypassCacheOnCookie': ?bypassCacheOnCookie,
      'cacheByDeviceType': ?cacheByDeviceType,
      'cacheDeceptionArmor': ?cacheDeceptionArmor,
      'cacheKeyFields':
          ?pulumi.Input.mapOptionalInputValue<
            PageRuleActionsCacheKeyFields,
            Map<String, dynamic>
          >(cacheKeyFields, (value) => value.toMap()),
      'cacheLevel': ?cacheLevel,
      'cacheOnCookie': ?cacheOnCookie,
      'cacheTtlByStatus': ?cacheTtlByStatus,
      'disableApps': ?disableApps,
      'disablePerformance': ?disablePerformance,
      'disableSecurity': ?disableSecurity,
      'disableZaraz': ?disableZaraz,
      'edgeCacheTtl': ?edgeCacheTtl,
      'emailObfuscation': ?emailObfuscation,
      'explicitCacheControl': ?explicitCacheControl,
      'forwardingUrl':
          ?pulumi.Input.mapOptionalInputValue<
            PageRuleActionsForwardingUrl,
            Map<String, dynamic>
          >(forwardingUrl, (value) => value.toMap()),
      'hostHeaderOverride': ?hostHeaderOverride,
      'ipGeolocation': ?ipGeolocation,
      'mirage': ?mirage,
      'opportunisticEncryption': ?opportunisticEncryption,
      'originErrorPagePassThru': ?originErrorPagePassThru,
      'polish': ?polish,
      'resolveOverride': ?resolveOverride,
      'respectStrongEtag': ?respectStrongEtag,
      'responseBuffering': ?responseBuffering,
      'rocketLoader': ?rocketLoader,
      'securityLevel': ?securityLevel,
      'sortQueryStringForCache': ?sortQueryStringForCache,
      'ssl': ?ssl,
      'trueClientIpHeader': ?trueClientIpHeader,
      'waf': ?waf,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alwaysUseHttps: pulumi.decodeOptionalInput(
        map['alwaysUseHttps'],
        pulumi.decodeBool,
      ),
      automaticHttpsRewrites: pulumi.decodeOptionalInput(
        map['automaticHttpsRewrites'],
        pulumi.decodeString,
      ),
      browserCacheTtl: pulumi.decodeOptionalInput(
        map['browserCacheTtl'],
        pulumi.decodeInt,
      ),
      browserCheck: pulumi.decodeOptionalInput(
        map['browserCheck'],
        pulumi.decodeString,
      ),
      bypassCacheOnCookie: pulumi.decodeOptionalInput(
        map['bypassCacheOnCookie'],
        pulumi.decodeString,
      ),
      cacheByDeviceType: pulumi.decodeOptionalInput(
        map['cacheByDeviceType'],
        pulumi.decodeString,
      ),
      cacheDeceptionArmor: pulumi.decodeOptionalInput(
        map['cacheDeceptionArmor'],
        pulumi.decodeString,
      ),
      cacheKeyFields: pulumi.decodeOptionalObjectInput(
        map['cacheKeyFields'],
        PageRuleActionsCacheKeyFields.fromMap,
      ),
      cacheLevel: pulumi.decodeOptionalInput(
        map['cacheLevel'],
        pulumi.decodeString,
      ),
      cacheOnCookie: pulumi.decodeOptionalInput(
        map['cacheOnCookie'],
        pulumi.decodeString,
      ),
      cacheTtlByStatus: pulumi.decodeOptionalInput(
        map['cacheTtlByStatus'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      disableApps: pulumi.decodeOptionalInput(
        map['disableApps'],
        pulumi.decodeBool,
      ),
      disablePerformance: pulumi.decodeOptionalInput(
        map['disablePerformance'],
        pulumi.decodeBool,
      ),
      disableSecurity: pulumi.decodeOptionalInput(
        map['disableSecurity'],
        pulumi.decodeBool,
      ),
      disableZaraz: pulumi.decodeOptionalInput(
        map['disableZaraz'],
        pulumi.decodeBool,
      ),
      edgeCacheTtl: pulumi.decodeOptionalInput(
        map['edgeCacheTtl'],
        pulumi.decodeInt,
      ),
      emailObfuscation: pulumi.decodeOptionalInput(
        map['emailObfuscation'],
        pulumi.decodeString,
      ),
      explicitCacheControl: pulumi.decodeOptionalInput(
        map['explicitCacheControl'],
        pulumi.decodeString,
      ),
      forwardingUrl: pulumi.decodeOptionalObjectInput(
        map['forwardingUrl'],
        PageRuleActionsForwardingUrl.fromMap,
      ),
      hostHeaderOverride: pulumi.decodeOptionalInput(
        map['hostHeaderOverride'],
        pulumi.decodeString,
      ),
      ipGeolocation: pulumi.decodeOptionalInput(
        map['ipGeolocation'],
        pulumi.decodeString,
      ),
      mirage: pulumi.decodeOptionalInput(map['mirage'], pulumi.decodeString),
      opportunisticEncryption: pulumi.decodeOptionalInput(
        map['opportunisticEncryption'],
        pulumi.decodeString,
      ),
      originErrorPagePassThru: pulumi.decodeOptionalInput(
        map['originErrorPagePassThru'],
        pulumi.decodeString,
      ),
      polish: pulumi.decodeOptionalInput(map['polish'], pulumi.decodeString),
      resolveOverride: pulumi.decodeOptionalInput(
        map['resolveOverride'],
        pulumi.decodeString,
      ),
      respectStrongEtag: pulumi.decodeOptionalInput(
        map['respectStrongEtag'],
        pulumi.decodeString,
      ),
      responseBuffering: pulumi.decodeOptionalInput(
        map['responseBuffering'],
        pulumi.decodeString,
      ),
      rocketLoader: pulumi.decodeOptionalInput(
        map['rocketLoader'],
        pulumi.decodeString,
      ),
      securityLevel: pulumi.decodeOptionalInput(
        map['securityLevel'],
        pulumi.decodeString,
      ),
      sortQueryStringForCache: pulumi.decodeOptionalInput(
        map['sortQueryStringForCache'],
        pulumi.decodeString,
      ),
      ssl: pulumi.decodeOptionalInput(map['ssl'], pulumi.decodeString),
      trueClientIpHeader: pulumi.decodeOptionalInput(
        map['trueClientIpHeader'],
        pulumi.decodeString,
      ),
      waf: pulumi.decodeOptionalInput(map['waf'], pulumi.decodeString),
    );
  }
}
