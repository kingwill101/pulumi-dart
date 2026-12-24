// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'category.dart';
import 'identity.dart';

/// Windows Update represents the metadata about the update for the Windows operating system. The fields in this message come from the Windows Update API documented at https://docs.microsoft.com/en-us/windows/win32/api/wuapi/nn-wuapi-iupdate.
class const WindowsUpdate({
  /// The list of categories to which the update belongs.
  final pulumi.Input<List<Category>?>? categories,

  /// The localized description of the update.
  final pulumi.Input<String?>? description,

  /// Required - The unique identifier for the update.
  final pulumi.Input<Identity?>? identity,

  /// The Microsoft Knowledge Base article IDs that are associated with the update.
  final pulumi.Input<List<String>?>? kbArticleIds,

  /// The last published timestamp of the update.
  final pulumi.Input<String?>? lastPublishedTimestamp,

  /// The hyperlink to the support information for the update.
  final pulumi.Input<String?>? supportUrl,

  /// The localized title of the update.
  final pulumi.Input<String?>? title,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'categories':
          ?pulumi.Input.mapOptionalInputValue<
            List<Category>,
            List<Map<String, dynamic>>
          >(
            categories,
            (value) => pulumi.Input.encodeList<Category, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'description': ?description,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<Identity, Map<String, dynamic>>(
            identity,
            (value) => value.toMap(),
          ),
      'kbArticleIds': ?kbArticleIds,
      'lastPublishedTimestamp': ?lastPublishedTimestamp,
      'supportUrl': ?supportUrl,
      'title': ?title,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      categories: pulumi.decodeOptionalInput(
        map['categories'],
        (value) => pulumi.decodeObjectList(value, Category.fromMap),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        Identity.fromMap,
      ),
      kbArticleIds: pulumi.decodeOptionalInput(
        map['kbArticleIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      lastPublishedTimestamp: pulumi.decodeOptionalInput(
        map['lastPublishedTimestamp'],
        pulumi.decodeString,
      ),
      supportUrl: pulumi.decodeOptionalInput(
        map['supportUrl'],
        pulumi.decodeString,
      ),
      title: pulumi.decodeOptionalInput(map['title'], pulumi.decodeString),
    );
  }
}
