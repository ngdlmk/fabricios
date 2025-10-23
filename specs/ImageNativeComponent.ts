import type { HostComponent, ViewProps } from 'react-native';
import { codegenNativeComponent, codegenNativeCommands } from 'react-native';
import * as React from 'react';

export interface NativeProps extends ViewProps {}

type ComponentType = HostComponent<NativeProps>;

// codegen still requires ElementRef, not ComponentRef
export interface FabricImageCommands {
  setImageUrl: (ref: React.ElementRef<ComponentType>, url: string) => void;
  setColor: (ref: React.ElementRef<ComponentType>, color: string) => void;
}

export const Commands = codegenNativeCommands<FabricImageCommands>({
  supportedCommands: [
    'setImageUrl'
    ,'setColor'
  ],
});

export default codegenNativeComponent<NativeProps>(
  'ImageNative',
) as ComponentType;
