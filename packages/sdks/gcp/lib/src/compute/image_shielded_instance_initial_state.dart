// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'image_shielded_instance_initial_state_db.dart';
import 'image_shielded_instance_initial_state_dbx.dart';
import 'image_shielded_instance_initial_state_kek.dart';
import 'image_shielded_instance_initial_state_pk.dart';

class const ImageShieldedInstanceInitialState({
  /// The Key Database (db).
  /// Structure is documented below.
  final pulumi.Input<List<ImageShieldedInstanceInitialStateDb>?>? dbs,

  /// The forbidden key database (dbx).
  /// Structure is documented below.
  final pulumi.Input<List<ImageShieldedInstanceInitialStateDbx>?>? dbxs,

  /// The Key Exchange Key (KEK).
  /// Structure is documented below.
  final pulumi.Input<List<ImageShieldedInstanceInitialStateKek>?>? keks,

  /// The Platform Key (PK).
  /// Structure is documented below.
  final pulumi.Input<ImageShieldedInstanceInitialStatePk?>? pk,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dbs':
          ?pulumi.Input.mapOptionalInputValue<
            List<ImageShieldedInstanceInitialStateDb>,
            List<Map<String, dynamic>>
          >(
            dbs,
            (value) =>
                pulumi.Input.encodeList<
                  ImageShieldedInstanceInitialStateDb,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dbxs':
          ?pulumi.Input.mapOptionalInputValue<
            List<ImageShieldedInstanceInitialStateDbx>,
            List<Map<String, dynamic>>
          >(
            dbxs,
            (value) =>
                pulumi.Input.encodeList<
                  ImageShieldedInstanceInitialStateDbx,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'keks':
          ?pulumi.Input.mapOptionalInputValue<
            List<ImageShieldedInstanceInitialStateKek>,
            List<Map<String, dynamic>>
          >(
            keks,
            (value) =>
                pulumi.Input.encodeList<
                  ImageShieldedInstanceInitialStateKek,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'pk':
          ?pulumi.Input.mapOptionalInputValue<
            ImageShieldedInstanceInitialStatePk,
            Map<String, dynamic>
          >(pk, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dbs: pulumi.decodeOptionalInput(
        map['dbs'],
        (value) => pulumi.decodeObjectList(
          value,
          ImageShieldedInstanceInitialStateDb.fromMap,
        ),
      ),
      dbxs: pulumi.decodeOptionalInput(
        map['dbxs'],
        (value) => pulumi.decodeObjectList(
          value,
          ImageShieldedInstanceInitialStateDbx.fromMap,
        ),
      ),
      keks: pulumi.decodeOptionalInput(
        map['keks'],
        (value) => pulumi.decodeObjectList(
          value,
          ImageShieldedInstanceInitialStateKek.fromMap,
        ),
      ),
      pk: pulumi.decodeOptionalObjectInput(
        map['pk'],
        ImageShieldedInstanceInitialStatePk.fromMap,
      ),
    );
  }
}
