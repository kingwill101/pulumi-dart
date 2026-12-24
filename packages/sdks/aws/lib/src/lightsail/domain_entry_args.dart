// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_lightsail_domain_entry_domain_entry_args_doc}
/// The set of arguments for DomainEntry.
/// {@endtemplate}
/// {@macro pulumi_lightsail_domain_entry_domain_entry_args_doc}
class const DomainEntryArgs({
  /// Name of the Lightsail domain in which to create the entry.
  required final pulumi.Input<String> domainName,

  /// Whether the entry should be an alias. Default: `false`.
  final pulumi.Input<bool?>? isAlias,

  /// Name of the entry record.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Target of the domain entry.
  required final pulumi.Input<String> target,

  /// Type of record. Valid values: `A`, `AAAA`, `CNAME`, `MX`, `NS`, `SOA`, `SRV`, `TXT`.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domainName': domainName,
      'isAlias': ?isAlias,
      'name': ?name,
      'region': ?region,
      'target': target,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domainName: pulumi.decodeInput(map['domainName'], pulumi.decodeString),
      isAlias: pulumi.decodeOptionalInput(map['isAlias'], pulumi.decodeBool),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      target: pulumi.decodeInput(map['target'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
