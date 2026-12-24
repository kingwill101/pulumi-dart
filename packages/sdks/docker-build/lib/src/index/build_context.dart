// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'context.dart';

class const BuildContext({
  /// Resources to use for build context.
  ///
  /// The location can be:
  /// * A relative or absolute path to a local directory (`.`, `./app`,
  /// `/app`, etc.).
  /// * A remote URL of a Git repository, tarball, or plain text file
  /// (`https://github.com/user/myrepo.git`, `http://server/context.tar.gz`,
  /// etc.).
  required final pulumi.Input<String> location,

  /// Additional build contexts to use.
  ///
  /// These contexts are accessed with `FROM name` or `--from=name`
  /// statements when using Dockerfile 1.4+ syntax.
  ///
  /// Values can be local paths, HTTP URLs, or  `docker-image://` images.
  final pulumi.Input<Map<String, Context>?>? named,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': location,
      'named':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, Context>,
            Map<String, Map<String, dynamic>>
          >(
            named,
            (value) =>
                pulumi.Input.encodeMapValues<Context, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      named: pulumi.decodeOptionalInput(
        map['named'],
        (value) => pulumi.decodeObjectMap(value, Context.fromMap),
      ),
    );
  }
}
