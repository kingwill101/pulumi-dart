// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RepositoryCreationTemplateImageTagMutabilityExclusionFilter({
  /// The filter pattern to use for excluding image tags from the mutability setting. Must contain only letters, numbers, and special characters (._*-). Each filter can be up to 128 characters long and can contain a maximum of 2 wildcards (*).
  required final pulumi.Input<String> filter,

  /// The type of filter to use. Must be `WILDCARD`.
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
