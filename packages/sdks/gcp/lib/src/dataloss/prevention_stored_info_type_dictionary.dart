// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'prevention_stored_info_type_dictionary_cloud_storage_path.dart';
import 'prevention_stored_info_type_dictionary_word_list.dart';

class const PreventionStoredInfoTypeDictionary({
  /// Newline-delimited file of words in Cloud Storage. Only a single file is accepted.
  /// Structure is documented below.
  final pulumi.Input<PreventionStoredInfoTypeDictionaryCloudStoragePath?>?
  cloudStoragePath,

  /// List of words or phrases to search for.
  /// Structure is documented below.
  final pulumi.Input<PreventionStoredInfoTypeDictionaryWordList?>? wordList,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudStoragePath':
          ?pulumi.Input.mapOptionalInputValue<
            PreventionStoredInfoTypeDictionaryCloudStoragePath,
            Map<String, dynamic>
          >(cloudStoragePath, (value) => value.toMap()),
      'wordList':
          ?pulumi.Input.mapOptionalInputValue<
            PreventionStoredInfoTypeDictionaryWordList,
            Map<String, dynamic>
          >(wordList, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudStoragePath: pulumi.decodeOptionalObjectInput(
        map['cloudStoragePath'],
        PreventionStoredInfoTypeDictionaryCloudStoragePath.fromMap,
      ),
      wordList: pulumi.decodeOptionalObjectInput(
        map['wordList'],
        PreventionStoredInfoTypeDictionaryWordList.fromMap,
      ),
    );
  }
}
