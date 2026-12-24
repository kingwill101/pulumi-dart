// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WorkforcePoolProviderExtendedAttributesOauth2ClientQueryParameters({
  /// The filter used to request specific records from IdP. In case of attributes type as AZURE_AD_GROUPS_ID, it represents the
  /// filter used to request specific groups for users from IdP. By default, all of the groups associated with the user are fetched. The
  /// groups should be security enabled. See https://learn.microsoft.com/en-us/graph/search-query-parameter for more details.
  final pulumi.Input<String?>? filter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'filter': ?filter};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filter: pulumi.decodeOptionalInput(map['filter'], pulumi.decodeString),
    );
  }
}
