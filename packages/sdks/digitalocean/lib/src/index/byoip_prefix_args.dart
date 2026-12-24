// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_byoip_prefix_byoip_prefix_args_doc}
/// The set of arguments for ByoipPrefix.
/// {@endtemplate}
/// {@macro pulumi_index_byoip_prefix_byoip_prefix_args_doc}
class const ByoipPrefixArgs({
  /// A boolean indicating whether the prefix should be advertised.
  /// Defaults to `false`.
  final pulumi.Input<bool?>? advertised,

  /// The CIDR notation of the prefix (e.g., "192.0.2.0/24").
  required final pulumi.Input<String> prefix,

  /// The DigitalOcean region where the prefix will be deployed.
  required final pulumi.Input<String> region,

  /// The cryptographic signature proving ownership of the prefix.
  /// This is required during creation but can be omitted in subsequent updates.
  final pulumi.Input<String?>? signature,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'advertised': ?advertised,
      'prefix': prefix,
      'region': region,
      'signature': ?signature,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      advertised: pulumi.decodeOptionalInput(
        map['advertised'],
        pulumi.decodeBool,
      ),
      prefix: pulumi.decodeInput(map['prefix'], pulumi.decodeString),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
      signature: pulumi.decodeOptionalInput(
        map['signature'],
        pulumi.decodeString,
      ),
    );
  }
}
