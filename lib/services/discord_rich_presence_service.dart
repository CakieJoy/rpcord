import 'package:dart_discord_rpc/dart_discord_rpc.dart';
import 'package:rpcord/pages/home.dart';

DiscordRPC rpc = DiscordRPC(applicationId: app_id.text);

class DiscordRichPresenceService {
  void RPC_start(){
    rpc.start(autoRegister: true);
    rpc.updatePresence(
      DiscordPresence(
        state: rpc_state.text,
        details: rpc_details.text,
        startTimeStamp: DateTime.now().millisecondsSinceEpoch,
        largeImageKey: rpc_image.text
    ),
);
  }
    void RPC_stop(){
      rpc.clearPresence();
;
  }
}