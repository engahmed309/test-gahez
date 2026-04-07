// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'current_user_entity.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class CurrentUserEntityAdapter extends TypeAdapter<CurrentUserEntity> {
  @override
  final int typeId = 30;

  @override
  CurrentUserEntity read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return CurrentUserEntity(
      statusCode: fields[0] as int?,
      metaJson: fields[1] as String?,
      succeeded: fields[2] as bool?,
      message: fields[3] as String?,
      errorsJson: fields[4] as String?,
      id: fields[5] as String?,
      email: fields[6] as String?,
      fullName: fields[7] as String?,
      phoneNumber: fields[8] as String?,
      roles: (fields[9] as List?)?.cast<String>(),
      createdAt: fields[10] as DateTime?,
      updatedAt: fields[11] as DateTime?,
      avatarUrl: fields[12] as String?,
      isActive: fields[13] as bool?,
      isOver18Confirmed: fields[14] as bool?,
      nationalId: fields[15] as String?,
      dateOfBirth: fields[16] as DateTime?,
      address: fields[17] as String?,
      latitude: fields[18] as double?,
      longitude: fields[19] as double?,
      idImageFront: fields[20] as String?,
      idImageBack: fields[21] as String?,
      unreadNotificationsCount: fields[22] as int?,
      unreadMessagesCount: fields[23] as int?,
      providerId: fields[24] as String?,
      providerBusinessDescription: fields[25] as String?,
      providerIsVerified: fields[26] as bool?,
      providerAverageRating: fields[27] as double?,
      providerCompletedTasks: fields[28] as int?,
      providerCreatedAt: fields[29] as DateTime?,
      providerServiceCategoriesJson: fields[30] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, CurrentUserEntity obj) {
    writer
      ..writeByte(31)
      ..writeByte(0)
      ..write(obj.statusCode)
      ..writeByte(1)
      ..write(obj.metaJson)
      ..writeByte(2)
      ..write(obj.succeeded)
      ..writeByte(3)
      ..write(obj.message)
      ..writeByte(4)
      ..write(obj.errorsJson)
      ..writeByte(5)
      ..write(obj.id)
      ..writeByte(6)
      ..write(obj.email)
      ..writeByte(7)
      ..write(obj.fullName)
      ..writeByte(8)
      ..write(obj.phoneNumber)
      ..writeByte(9)
      ..write(obj.roles)
      ..writeByte(10)
      ..write(obj.createdAt)
      ..writeByte(11)
      ..write(obj.updatedAt)
      ..writeByte(12)
      ..write(obj.avatarUrl)
      ..writeByte(13)
      ..write(obj.isActive)
      ..writeByte(14)
      ..write(obj.isOver18Confirmed)
      ..writeByte(15)
      ..write(obj.nationalId)
      ..writeByte(16)
      ..write(obj.dateOfBirth)
      ..writeByte(17)
      ..write(obj.address)
      ..writeByte(18)
      ..write(obj.latitude)
      ..writeByte(19)
      ..write(obj.longitude)
      ..writeByte(20)
      ..write(obj.idImageFront)
      ..writeByte(21)
      ..write(obj.idImageBack)
      ..writeByte(22)
      ..write(obj.unreadNotificationsCount)
      ..writeByte(23)
      ..write(obj.unreadMessagesCount)
      ..writeByte(24)
      ..write(obj.providerId)
      ..writeByte(25)
      ..write(obj.providerBusinessDescription)
      ..writeByte(26)
      ..write(obj.providerIsVerified)
      ..writeByte(27)
      ..write(obj.providerAverageRating)
      ..writeByte(28)
      ..write(obj.providerCompletedTasks)
      ..writeByte(29)
      ..write(obj.providerCreatedAt)
      ..writeByte(30)
      ..write(obj.providerServiceCategoriesJson);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CurrentUserEntityAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
