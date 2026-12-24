// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetRepositoryCreationTemplateImageTagMutabilityExclusionFilter({
  /// The filter pattern to use for excluding image tags from the mutability setting.
  required final pulumi.Input<String> filter,

  /// The type of filter to use.
  required final pulumi.Input<String> filterType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'filter': filter, 'filterType': filterType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filter: pulumi.decodeInput(map['filter'], pulumi.decodeString),
      filterType: pulumi.decodeInput(map['filterType'], pulumi.decodeString),
    );
  }
}
