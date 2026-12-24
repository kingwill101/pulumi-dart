// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The request paging configuration.
class const RestApiPollerRequestPagingConfigResponse({
  /// Page size
  final pulumi.Input<int?>? pageSize,

  /// Page size parameter name
  final pulumi.Input<String?>? pageSizeParameterName,

  /// Type of paging
  required final pulumi.Input<String> pagingType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'pageSize': ?pageSize,
      'pageSizeParameterName': ?pageSizeParameterName,
      'pagingType': pagingType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      pageSize: pulumi.decodeOptionalInput(map['pageSize'], pulumi.decodeInt),
      pageSizeParameterName: pulumi.decodeOptionalInput(
        map['pageSizeParameterName'],
        pulumi.decodeString,
      ),
      pagingType: pulumi.decodeInput(map['pagingType'], pulumi.decodeString),
    );
  }
}
