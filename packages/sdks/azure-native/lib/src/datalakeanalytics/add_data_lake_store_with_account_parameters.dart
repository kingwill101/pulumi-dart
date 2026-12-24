// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The parameters used to add a new Data Lake Store account while creating a new Data Lake Analytics account.
class const AddDataLakeStoreWithAccountParameters({
  /// The unique name of the Data Lake Store account to add.
  required final pulumi.Input<String> name,

  /// The optional suffix for the Data Lake Store account.
  final pulumi.Input<String?>? suffix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'suffix': ?suffix};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      suffix: pulumi.decodeOptionalInput(map['suffix'], pulumi.decodeString),
    );
  }
}
