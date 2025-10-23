/**
 * Sample React Native App
 * https://github.com/facebook/react-native
 *
 * @format
 */

import { TouchableOpacity, View } from 'react-native';
import Image, { Commands } from './specs/ImageNativeComponent';
import { useRef } from 'react';
function App() {
  const ref = useRef(null);

  const sendCommand = () => {
    Commands.setColor(ref.current, 'green');
  };

  const changeImage = () => {
    Commands.setImageUrl(
      ref.current,
      'https://i.kym-cdn.com/entries/icons/facebook/000/008/005/are_you_not_entertained_meme_banner.jpg',
    );
  };

  return (
    <View style={{ flex: 1, backgroundColor: 'green' }}>
      <View style={{ height: 200, width: 200, backgroundColor: 'red' }}>
        <Image ref={ref} />
      </View>
      <TouchableOpacity
        onPress={changeImage}
        style={{
          position: 'absolute',
          top: 100,
          left: 100,
          width: 100,
          height: 50,
          backgroundColor: 'red',
        }}
      />
    </View>
  );
}

export default App;
