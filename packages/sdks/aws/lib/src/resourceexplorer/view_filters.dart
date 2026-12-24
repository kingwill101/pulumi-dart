// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ViewFilters({
  /// The string that contains the search keywords, prefixes, and operators to control the results that can be returned by a search operation. For more details, see [Search query syntax](https://docs.aws.amazon.com/resource-explorer/latest/userguide/using-search-query-syntax.html).
  required final pulumi.Input<String> filterString,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'filterString': filterString};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filterString: pulumi.decodeInput(
        map['filterString'],
        pulumi.decodeString,
      ),
    );
  }
}
