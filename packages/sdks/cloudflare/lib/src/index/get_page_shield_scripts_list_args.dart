// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_page_shield_scripts_list_get_page_shield_scripts_list_args_doc}
/// Arguments for getPageShieldScriptsList.
/// {@endtemplate}
/// {@macro pulumi_index_get_page_shield_scripts_list_get_page_shield_scripts_list_args_doc}
class const GetPageShieldScriptsListArgs({
  /// The direction used to sort returned scripts.
  /// Available values: "asc", "desc".
  final pulumi.Input<String?>? direction,

  /// When true, excludes scripts seen in a `/cdn-cgi` path from the returned scripts. The default value is true.
  final pulumi.Input<bool?>? excludeCdnCgi,

  /// When true, excludes duplicate scripts. We consider a script duplicate of another if their javascript
  /// content matches and they share the same url host and zone hostname. In such case, we return the most
  /// recent script for the URL host and zone hostname combination.
  final pulumi.Input<bool?>? excludeDuplicates,

  /// Excludes scripts whose URL contains one of the URL-encoded URLs separated by commas.
  final pulumi.Input<String?>? excludeUrls,

  /// Export the list of scripts as a file, limited to 50000 entries.
  /// Available values: "csv".
  final pulumi.Input<String?>? export,

  /// Includes scripts that match one or more URL-encoded hostnames separated by commas.
  final pulumi.Input<String?>? hosts,
  final pulumi.Input<int?>? maxItems,
  final pulumi.Input<String?>? orderBy,
  final pulumi.Input<String?>? page,
  final pulumi.Input<String?>? pageUrl,
  final pulumi.Input<double?>? perPage,
  final pulumi.Input<bool?>? prioritizeMalicious,
  final pulumi.Input<String?>? status,
  final pulumi.Input<String?>? urls,
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'direction': ?direction,
      'excludeCdnCgi': ?excludeCdnCgi,
      'excludeDuplicates': ?excludeDuplicates,
      'excludeUrls': ?excludeUrls,
      'export': ?export,
      'hosts': ?hosts,
      'maxItems': ?maxItems,
      'orderBy': ?orderBy,
      'page': ?page,
      'pageUrl': ?pageUrl,
      'perPage': ?perPage,
      'prioritizeMalicious': ?prioritizeMalicious,
      'status': ?status,
      'urls': ?urls,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      direction: pulumi.decodeOptionalInput(
        map['direction'],
        pulumi.decodeString,
      ),
      excludeCdnCgi: pulumi.decodeOptionalInput(
        map['excludeCdnCgi'],
        pulumi.decodeBool,
      ),
      excludeDuplicates: pulumi.decodeOptionalInput(
        map['excludeDuplicates'],
        pulumi.decodeBool,
      ),
      excludeUrls: pulumi.decodeOptionalInput(
        map['excludeUrls'],
        pulumi.decodeString,
      ),
      export: pulumi.decodeOptionalInput(map['export'], pulumi.decodeString),
      hosts: pulumi.decodeOptionalInput(map['hosts'], pulumi.decodeString),
      maxItems: pulumi.decodeOptionalInput(map['maxItems'], pulumi.decodeInt),
      orderBy: pulumi.decodeOptionalInput(map['orderBy'], pulumi.decodeString),
      page: pulumi.decodeOptionalInput(map['page'], pulumi.decodeString),
      pageUrl: pulumi.decodeOptionalInput(map['pageUrl'], pulumi.decodeString),
      perPage: pulumi.decodeOptionalInput(map['perPage'], pulumi.decodeNumber),
      prioritizeMalicious: pulumi.decodeOptionalInput(
        map['prioritizeMalicious'],
        pulumi.decodeBool,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      urls: pulumi.decodeOptionalInput(map['urls'], pulumi.decodeString),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
