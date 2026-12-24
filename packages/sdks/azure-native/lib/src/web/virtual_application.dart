// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_directory.dart';

/// Virtual application in an app.
class const VirtualApplication({
  /// Physical path.
  final pulumi.Input<String?>? physicalPath,

  /// &lt;code&gt;true&lt;/code&gt; if preloading is enabled; otherwise, &lt;code&gt;false&lt;/code&gt;.
  final pulumi.Input<bool?>? preloadEnabled,

  /// Virtual directories for virtual application.
  final pulumi.Input<List<VirtualDirectory>?>? virtualDirectories,

  /// Virtual path.
  final pulumi.Input<String?>? virtualPath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'physicalPath': ?physicalPath,
      'preloadEnabled': ?preloadEnabled,
      'virtualDirectories':
          ?pulumi.Input.mapOptionalInputValue<
            List<VirtualDirectory>,
            List<Map<String, dynamic>>
          >(
            virtualDirectories,
            (value) =>
                pulumi.Input.encodeList<VirtualDirectory, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'virtualPath': ?virtualPath,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      physicalPath: pulumi.decodeOptionalInput(
        map['physicalPath'],
        pulumi.decodeString,
      ),
      preloadEnabled: pulumi.decodeOptionalInput(
        map['preloadEnabled'],
        pulumi.decodeBool,
      ),
      virtualDirectories: pulumi.decodeOptionalInput(
        map['virtualDirectories'],
        (value) => pulumi.decodeObjectList(value, VirtualDirectory.fromMap),
      ),
      virtualPath: pulumi.decodeOptionalInput(
        map['virtualPath'],
        pulumi.decodeString,
      ),
    );
  }
}
