// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'notebook_preparation_error_response.dart';

class const NotebookResourceInfoResponse({
  final pulumi.Input<String?>? fqdn,
  final pulumi.Input<bool?>? isPrivateLinkEnabled,

  /// The error that occurs when preparing notebook.
  final pulumi.Input<NotebookPreparationErrorResponse?>?
  notebookPreparationError,

  /// the data plane resourceId that used to initialize notebook component
  final pulumi.Input<String?>? resourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fqdn': ?fqdn,
      'isPrivateLinkEnabled': ?isPrivateLinkEnabled,
      'notebookPreparationError':
          ?pulumi.Input.mapOptionalInputValue<
            NotebookPreparationErrorResponse,
            Map<String, dynamic>
          >(notebookPreparationError, (value) => value.toMap()),
      'resourceId': ?resourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fqdn: pulumi.decodeOptionalInput(map['fqdn'], pulumi.decodeString),
      isPrivateLinkEnabled: pulumi.decodeOptionalInput(
        map['isPrivateLinkEnabled'],
        pulumi.decodeBool,
      ),
      notebookPreparationError: pulumi.decodeOptionalObjectInput(
        map['notebookPreparationError'],
        NotebookPreparationErrorResponse.fromMap,
      ),
      resourceId: pulumi.decodeOptionalInput(
        map['resourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
