// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The parameters used to create a new trusted identity provider while creating a new Data Lake Store account.
class const CreateTrustedIdProviderWithAccountParameters({
  /// The URL of this trusted identity provider.
  required final pulumi.Input<String> idProvider,

  /// The unique name of the trusted identity provider to create.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'idProvider': idProvider, 'name': name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      idProvider: pulumi.decodeInput(map['idProvider'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
