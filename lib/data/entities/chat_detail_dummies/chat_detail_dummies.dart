class ChatDetailDummies {
  final String chat;
  final String type;
  final String time;

  const ChatDetailDummies({
    required this.chat,
    required this.type,
    required this.time,
  });

  static List<ChatDetailDummies> chatDetailList() {
    return [
      const ChatDetailDummies(
        chat: 'Hi, Ben! Any update today?',
        type: 'send',
        time: '13:00',
      ),
      const ChatDetailDummies(
        chat: 'I would like to make an offer',
        type: 'send',
        time: '13:00',
      ),
      const ChatDetailDummies(
        chat: 'Sure',
        type: 'receive',
        time: '13:00',
      ),
      const ChatDetailDummies(
        chat: 'Rp4.950.000',
        type: 'offer',
        time: '13:00',
      ),
      const ChatDetailDummies(
        chat: 'Rp4.950.000',
        type: 'price_update',
        time: '13:10',
      ),
      const ChatDetailDummies(
        chat: 'Yes, i accept your offer',
        type: 'receive',
        time: '13:30',
      ),
    ];
  }
}
