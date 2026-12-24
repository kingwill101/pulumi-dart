// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AccountCustomDomain({
  /// The Custom Domain Name to use for the Storage Account, which will be validated by Azure.
  required final pulumi.Input<String> name,

  /// Should the Custom Domain Name be validated by using indirect CNAME validation?
  ///
  /// &gt; **Note:** [More information on Validation is available here](https://docs.microsoft.com/en-gb/azure/storage/blobs/storage-custom-domain-name)
  final pulumi.Input<bool?>? useSubdomain,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'useSubdomain': ?useSubdomain};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      useSubdomain: pulumi.decodeOptionalInput(
        map['useSubdomain'],
        pulumi.decodeBool,
      ),
    );
  }
}
