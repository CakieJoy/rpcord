import 'package:flutter/material.dart';
import 'package:rpcord/services/discord_rich_presence_service.dart';
import 'package:rpcord/services/save_data_service.dart';

var RPC = DiscordRichPresenceService();

TextEditingController rpc_details = TextEditingController();
TextEditingController rpc_state = TextEditingController();
TextEditingController app_id = TextEditingController();
TextEditingController rpc_image = TextEditingController();


class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Thanks for using my app!'),
      ),
      body: Center(child: Column(
        children: [TextField(
          decoration: InputDecoration(
            labelText: 'Application ID'
          ),
          obscureText: true,
           controller: app_id,
        ),
        TextField(
          decoration: InputDecoration(
            labelText: 'state'
          ),
           controller: rpc_state,
        ),
        TextField(
          decoration: InputDecoration(
            labelText: 'Details'
          ),
          controller: rpc_details,
        ),
        Text("If these fileds are empty they won't show up in the rich presence"),
                TextField(
          decoration: InputDecoration(
            labelText: 'Image'
          ),
          controller: rpc_image,
        ),
        ElevatedButton(onPressed: (){
          saveData();
          RPC.RPC_start();
        }, child: Text("Start")),
                ElevatedButton(onPressed: (){;
          RPC.RPC_stop();
        }, child: Text("Stop")),
        ElevatedButton(onPressed: ()async{;
          app_id.text = await readData('app-id-data') ?? '';
          rpc_state.text = await readData('rpc-state-data') ?? '';
          rpc_details.text = await readData('rpc-detail-data') ?? '';
          rpc_image.text = await readData('rpc-image-data') ?? '';
        }, child: Text("Recover Data (if data saved)"))
      ]
      ),),
    );
  }
}