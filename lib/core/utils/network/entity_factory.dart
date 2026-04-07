import '../../../features/auth/login/data/models/sign_in_model/sign_in_model.dart';
import '../../../features/auth/sign_up/data/models/get_categories/get_categories.dart';
import '../../../features/chat/data/models/chat_messages_model/chat_messages_model.dart';
import '../../../features/chat/data/models/conversations_model/conversations_model.dart';
import '../../../features/chat/data/models/create_conversation_model/create_conversation_model.dart';
import '../../../features/chat/data/models/send_message_model/send_message_model.dart';
import '../../../features/home/data/models/current_user_model/current_user_model.dart';
import '../../../features/home/data/models/get_all_providers_model/get_all_providers_model.dart';
import '../../../features/services/data/models/create_service_model.dart';
import '../../../features/user_module/my_orders/data/models/user_orders_model/user_orders_model.dart';
import 'base_response/general_response.dart';
import 'net_response.dart';

class EntityFactory {
  static T? generateOBJ<T>(json) {
    if (T.toString() == "BaseResponse") {
      return BaseResponse.fromJson(json) as T;
    } else if (T.toString() == "GeneralResponse") {
      return GeneralResponse.fromJson(json) as T;
    } else if (T.toString() == "SignInModel") {
      return SignInModel.fromJson(json) as T;
    } else if (T.toString() == "GetCategoriesModel") {
      return GetCategoriesModel.fromJson(json) as T;
    } else if (T.toString() == "CurrentUserModel") {
      return CurrentUserModel.fromJson(json) as T;
    } else if (T.toString() == "GetAllProvidersModel") {
      return GetAllProvidersModel.fromJson(json) as T;
    } else if (T.toString() == "CreateServiceModel") {
      return CreateServiceModel.fromJson(json) as T;
    } else if (T.toString() == "ConversationsModel") {
      return ConversationsModel.fromJson(json) as T;
    } else if (T.toString() == "ChatMessagesModel") {
      return ChatMessagesModel.fromJson(json) as T;
    } else if (T.toString() == "SendMessageModel") {
      return SendMessageModel.fromJson(json) as T;
    } else if (T.toString() == "CreateConversationModel") {
      return CreateConversationModel.fromJson(json) as T;
    } else if (T.toString() == "UserOrdersModel") {
      return UserOrdersModel.fromJson(json) as T;
    } else {
      return null;
    }
  }
}
