import 'story.dart';

class StoryBrain {
  int _storyNumber = 0;

  final List<Story> _storyData = const [
    // 0
    Story(
      storyTitle:
          'Bạn tỉnh dậy giữa một khu rừng lạ khi trời đã tối. Trước mặt có hai '
          'lối đi: một con đường mòn dẫn lên đồi và một dòng suối chảy xuống '
          'thung lũng.',
      choice1: 'Đi theo đường mòn lên đồi.',
      choice2: 'Đi dọc theo dòng suối.',
      nextStory1: 1,
      nextStory2: 2,
    ),
    // 1
    Story(
      storyTitle:
          'Trên đỉnh đồi có một căn chòi cũ, bên trong le lói ánh đèn. Bạn nghe '
          'thấy tiếng ai đó đang hát khe khẽ.',
      choice1: 'Gõ cửa căn chòi.',
      choice2: 'Lặng lẽ đi vòng qua căn chòi.',
      nextStory1: 3,
      nextStory2: 4,
    ),
    // 2
    Story(
      storyTitle:
          'Dòng suối dẫn bạn tới một chiếc thuyền nhỏ buộc ở bờ. Từ xa vọng lại '
          'tiếng sói tru.',
      choice1: 'Lên thuyền và chèo xuôi dòng.',
      choice2: 'Trèo lên cây để trú qua đêm.',
      nextStory1: 5,
      nextStory2: 4,
    ),
    // 3 - kết thúc
    Story(
      storyTitle:
          'Một bà cụ tốt bụng mở cửa, mời bạn bát cháo nóng rồi chỉ đường về '
          'làng. Bạn đã trở về nhà an toàn.',
      choice1: 'Bắt đầu lại',
      choice2: '',
      nextStory1: 0,
      nextStory2: 0,
    ),
    // 4 - kết thúc
    Story(
      storyTitle:
          'Bạn đi lạc trong bóng tối suốt cả đêm. Sáng hôm sau, đội cứu hộ tìm '
          'thấy bạn trong tình trạng kiệt sức nhưng vẫn bình an.',
      choice1: 'Bắt đầu lại',
      choice2: '',
      nextStory1: 0,
      nextStory2: 0,
    ),
    // 5 - kết thúc
    Story(
      storyTitle:
          'Con thuyền trôi ra tới một con sông lớn, nơi một ngư dân phát hiện và '
          'đưa bạn về thị trấn. Chuyến phiêu lưu kết thúc tốt đẹp!',
      choice1: 'Bắt đầu lại',
      choice2: '',
      nextStory1: 0,
      nextStory2: 0,
    ),
  ];

  String getStory() => _storyData[_storyNumber].storyTitle;

  String getChoice1() => _storyData[_storyNumber].choice1;

  String getChoice2() => _storyData[_storyNumber].choice2;

  void nextStory(int choiceNumber) {
    final story = _storyData[_storyNumber];
    _storyNumber = choiceNumber == 1 ? story.nextStory1 : story.nextStory2;
  }

  bool buttonShouldBeVisible() => _storyData[_storyNumber].choice2.isNotEmpty;
}
