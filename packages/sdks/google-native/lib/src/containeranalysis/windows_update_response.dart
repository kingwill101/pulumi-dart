// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'category_response.dart';
import 'identity_response.dart';

/// Windows Update represents the metadata about the update for the Windows operating system. The fields in this message come from the Windows Update API documented at https://docs.microsoft.com/en-us/windows/win32/api/wuapi/nn-wuapi-iupdate.
class const WindowsUpdateResponse({
  /// The list of categories to which the update belongs.
  required final pulumi.Input<List<CategoryResponse>> categories,

  /// The localized description of the update.
  required final pulumi.Input<String> description,

  /// Required - The unique identifier for the update.
  required final pulumi.Input<IdentityResponse> identity,

  /// The Microsoft Knowledge Base article IDs that are associated with the update.
  required final pulumi.Input<List<String>> kbArticleIds,

  /// The last published timestamp of the update.
  required final pulumi.Input<String> lastPublishedTimestamp,

  /// The hyperlink to the support information for the update.
  required final pulumi.Input<String> supportUrl,

  /// The localized title of the update.
  required final pulumi.Input<String> title,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'categories':
          pulumi.Input.mapInputValue<
            List<CategoryResponse>,
            List<Map<String, dynamic>>
          >(
            categories,
            (value) =>
                pulumi.Input.encodeList<CategoryResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'description': description,
      'identity':
          pulumi.Input.mapInputValue<IdentityResponse, Map<String, dynamic>>(
            identity,
            (value) => value.toMap(),
          ),
      'kbArticleIds': kbArticleIds,
      'lastPublishedTimestamp': lastPublishedTimestamp,
      'supportUrl': supportUrl,
      'title': title,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      categories: pulumi.decodeInput(
        map['categories'],
        (value) => pulumi.decodeObjectList(value, CategoryResponse.fromMap),
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      identity: pulumi.decodeObjectInput(
        map['identity'],
        IdentityResponse.fromMap,
      ),
      kbArticleIds: pulumi.decodeInput(
        map['kbArticleIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      lastPublishedTimestamp: pulumi.decodeInput(
        map['lastPublishedTimestamp'],
        pulumi.decodeString,
      ),
      supportUrl: pulumi.decodeInput(map['supportUrl'], pulumi.decodeString),
      title: pulumi.decodeInput(map['title'], pulumi.decodeString),
    );
  }
}
