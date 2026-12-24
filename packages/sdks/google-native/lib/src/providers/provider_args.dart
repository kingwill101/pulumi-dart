// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_providers_provider_args_doc}
/// The set of arguments for Provider.
/// {@endtemplate}
/// {@macro pulumi_providers_provider_args_doc}
class const ProviderArgs({
  /// Additional user-agent string to append to the default one (&lt;prod_name&gt;/&lt;ver&gt;).
  final pulumi.Input<String?>? appendUserAgent,

  /// This will disable the Pulumi Partner Name which is used if a custom `partnerName` isn't specified.
  final pulumi.Input<bool?>? disablePartnerName,

  /// A Google Partner Name to facilitate partner resource usage attribution.
  final pulumi.Input<String?>? partnerName,

  /// The default project to manage resources in. If another project is specified on a resource, it will take precedence.
  final pulumi.Input<String?>? project,

  /// The default region to manage resources in. If another region is specified on a regional resource, it will take precedence.
  final pulumi.Input<String?>? region,

  /// The default zone to manage resources in. Generally, this zone should be within the default region you specified. If another zone is specified on a zonal resource, it will take precedence.
  final pulumi.Input<String?>? zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appendUserAgent': ?appendUserAgent,
      'disablePartnerName': ?disablePartnerName,
      'partnerName': ?partnerName,
      'project': ?project,
      'region': ?region,
      'zone': ?zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appendUserAgent: pulumi.decodeOptionalInput(
        map['appendUserAgent'],
        pulumi.decodeString,
      ),
      disablePartnerName: pulumi.decodeOptionalInput(
        map['disablePartnerName'],
        pulumi.decodeBool,
      ),
      partnerName: pulumi.decodeOptionalInput(
        map['partnerName'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      zone: pulumi.decodeOptionalInput(map['zone'], pulumi.decodeString),
    );
  }
}
