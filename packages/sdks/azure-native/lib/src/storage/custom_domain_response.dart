// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The custom domain assigned to this storage account. This can be set via Update.
class const CustomDomainResponse({
  /// Gets or sets the custom domain name assigned to the storage account. Name is the CNAME source.
  required final pulumi.Input<String> name,

  /// Indicates whether indirect CName validation is enabled. Default value is false. This should only be set on updates.
  final pulumi.Input<bool?>? useSubDomainName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'useSubDomainName': ?useSubDomainName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      useSubDomainName: pulumi.decodeOptionalInput(
        map['useSubDomainName'],
        pulumi.decodeBool,
      ),
    );
  }
}
