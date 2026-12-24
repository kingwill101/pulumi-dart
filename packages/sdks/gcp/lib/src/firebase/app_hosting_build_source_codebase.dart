// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_hosting_build_source_codebase_author.dart';

class const AppHostingBuildSourceCodebase({
  /// (Output)
  /// Version control metadata for a user associated with a resolved codebase.
  /// Currently assumes a Git user.
  /// Structure is documented below.
  final pulumi.Input<List<AppHostingBuildSourceCodebaseAuthor>?>? authors,

  /// The branch in the codebase to build from, using the latest commit.
  final pulumi.Input<String?>? branch,

  /// The commit in the codebase to build from.
  ///
  ///
  /// &lt;a name="nestedSourceCodebaseAuthor"&gt;&lt;/a&gt;The `author` block contains:
  final pulumi.Input<String?>? commit,

  /// (Output)
  /// The message of a codebase change.
  final pulumi.Input<String?>? commitMessage,

  /// (Output)
  /// The time the change was made.
  final pulumi.Input<String?>? commitTime,

  /// (Output)
  /// The 'name' field in a Git user's git.config. Required by Git.
  final pulumi.Input<String?>? displayName,

  /// (Output)
  /// The full SHA-1 hash of a Git commit, if available.
  final pulumi.Input<String?>? hash,

  /// (Output)
  /// A URI linking to the codebase on an hosting provider's website. May
  /// not be valid if the commit has been rebased or force-pushed out of
  /// existence in the linked repository.
  final pulumi.Input<String?>? uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authors':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppHostingBuildSourceCodebaseAuthor>,
            List<Map<String, dynamic>>
          >(
            authors,
            (value) =>
                pulumi.Input.encodeList<
                  AppHostingBuildSourceCodebaseAuthor,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'branch': ?branch,
      'commit': ?commit,
      'commitMessage': ?commitMessage,
      'commitTime': ?commitTime,
      'displayName': ?displayName,
      'hash': ?hash,
      'uri': ?uri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authors: pulumi.decodeOptionalInput(
        map['authors'],
        (value) => pulumi.decodeObjectList(
          value,
          AppHostingBuildSourceCodebaseAuthor.fromMap,
        ),
      ),
      branch: pulumi.decodeOptionalInput(map['branch'], pulumi.decodeString),
      commit: pulumi.decodeOptionalInput(map['commit'], pulumi.decodeString),
      commitMessage: pulumi.decodeOptionalInput(
        map['commitMessage'],
        pulumi.decodeString,
      ),
      commitTime: pulumi.decodeOptionalInput(
        map['commitTime'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      hash: pulumi.decodeOptionalInput(map['hash'], pulumi.decodeString),
      uri: pulumi.decodeOptionalInput(map['uri'], pulumi.decodeString),
    );
  }
}
