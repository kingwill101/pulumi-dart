// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'export_docker.dart';
import 'export_image.dart';
import 'export_local.dart';
import 'export_oci.dart';
import 'export_registry.dart';
import 'export_tar.dart';

class const Export({
  /// A no-op export. Helpful for silencing the 'no exports' warning if you
  /// just want to populate caches.
  final pulumi.Input<Map<String, dynamic>?>? cacheonly,

  /// When `true` this entry will be excluded. Defaults to `false`.
  final pulumi.Input<bool?>? disabled,

  /// Export as a Docker image layout.
  final pulumi.Input<ExportDocker?>? docker,

  /// Outputs the build result into a container image format.
  final pulumi.Input<ExportImage?>? image,

  /// Export to a local directory as files and directories.
  final pulumi.Input<ExportLocal?>? local,

  /// Identical to the Docker exporter but uses OCI media types by default.
  final pulumi.Input<ExportOCI?>? oci,

  /// A raw string as you would provide it to the Docker CLI (e.g.,
  /// `type=docker`)
  final pulumi.Input<String?>? raw,

  /// Identical to the Image exporter, but pushes by default.
  final pulumi.Input<ExportRegistry?>? registry,

  /// Export to a local directory as a tarball.
  final pulumi.Input<ExportTar?>? tar,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cacheonly': ?cacheonly,
      'disabled': ?disabled,
      'docker':
          ?pulumi.Input.mapOptionalInputValue<
            ExportDocker,
            Map<String, dynamic>
          >(docker, (value) => value.toMap()),
      'image':
          ?pulumi.Input.mapOptionalInputValue<
            ExportImage,
            Map<String, dynamic>
          >(image, (value) => value.toMap()),
      'local':
          ?pulumi.Input.mapOptionalInputValue<
            ExportLocal,
            Map<String, dynamic>
          >(local, (value) => value.toMap()),
      'oci':
          ?pulumi.Input.mapOptionalInputValue<ExportOCI, Map<String, dynamic>>(
            oci,
            (value) => value.toMap(),
          ),
      'raw': ?raw,
      'registry':
          ?pulumi.Input.mapOptionalInputValue<
            ExportRegistry,
            Map<String, dynamic>
          >(registry, (value) => value.toMap()),
      'tar':
          ?pulumi.Input.mapOptionalInputValue<ExportTar, Map<String, dynamic>>(
            tar,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cacheonly: pulumi.decodeOptionalInput(
        map['cacheonly'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      disabled: pulumi.decodeOptionalInput(map['disabled'], pulumi.decodeBool),
      docker: pulumi.decodeOptionalObjectInput(
        map['docker'],
        ExportDocker.fromMap,
      ),
      image: pulumi.decodeOptionalObjectInput(
        map['image'],
        ExportImage.fromMap,
      ),
      local: pulumi.decodeOptionalObjectInput(
        map['local'],
        ExportLocal.fromMap,
      ),
      oci: pulumi.decodeOptionalObjectInput(map['oci'], ExportOCI.fromMap),
      raw: pulumi.decodeOptionalInput(map['raw'], pulumi.decodeString),
      registry: pulumi.decodeOptionalObjectInput(
        map['registry'],
        ExportRegistry.fromMap,
      ),
      tar: pulumi.decodeOptionalObjectInput(map['tar'], ExportTar.fromMap),
    );
  }
}
