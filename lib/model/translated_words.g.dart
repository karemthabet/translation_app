// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'translated_words.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class TranslatedWordsAdapter extends TypeAdapter<TranslatedWords> {
  @override
  final int typeId = 1;

  @override
  TranslatedWords read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return TranslatedWords(
      en: fields[0] as String?,
      ar: fields[1] as String?,
      it: fields[2] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, TranslatedWords obj) {
    writer
      ..writeByte(3)
      ..writeByte(0)
      ..write(obj.en)
      ..writeByte(1)
      ..write(obj.ar)
      ..writeByte(2)
      ..write(obj.it);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TranslatedWordsAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
