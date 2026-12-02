Shader "TextureFlow/GIF Regions" {
Properties {
 _MainTex ("Avatar picture",2D)="white" {}
 _AreaCount ("GIF spots",Float)=1
 [HideInInspector] _PlaybackClock ("Manual playback time (-1 automatic)",Float)=-1
 _Frames0 ("GIF frames 1",2DArray)="" {}
 _Ends0 ("Frame timing 1",2D)="white" {}
 _Mask0 ("Painted spot 1",2D)="black" {}
 _Info0 ("Frames duration speed brightness 1",Vector)=(1,1,1,1)
 _Layout0 ("Size and center 1",Vector)=(1,1,.5,.5)
 _Rotation0 ("Rotation 1",Float)=0
 _Frames1 ("GIF frames 2",2DArray)="" {}
 _Ends1 ("Frame timing 2",2D)="white" {}
 _Mask1 ("Painted spot 2",2D)="black" {}
 _Info1 ("Frames duration speed brightness 2",Vector)=(1,1,1,1)
 _Layout1 ("Size and center 2",Vector)=(1,1,.5,.5)
 _Rotation1 ("Rotation 2",Float)=0
 _Frames2 ("GIF frames 3",2DArray)="" {}
 _Ends2 ("Frame timing 3",2D)="white" {}
 _Mask2 ("Painted spot 3",2D)="black" {}
 _Info2 ("Frames duration speed brightness 3",Vector)=(1,1,1,1)
 _Layout2 ("Size and center 3",Vector)=(1,1,.5,.5)
 _Rotation2 ("Rotation 3",Float)=0
 _Frames3 ("GIF frames 4",2DArray)="" {}
 _Ends3 ("Frame timing 4",2D)="white" {}
 _Mask3 ("Painted spot 4",2D)="black" {}
 _Info3 ("Frames duration speed brightness 4",Vector)=(1,1,1,1)
 _Layout3 ("Size and center 4",Vector)=(1,1,.5,.5)
 _Rotation3 ("Rotation 4",Float)=0
 _Frames4 ("GIF frames 5",2DArray)="" {}
 _Ends4 ("Frame timing 5",2D)="white" {}
 _Mask4 ("Painted spot 5",2D)="black" {}
 _Info4 ("Frames duration speed brightness 5",Vector)=(1,1,1,1)
 _Layout4 ("Size and center 5",Vector)=(1,1,.5,.5)
 _Rotation4 ("Rotation 5",Float)=0
 _Frames5 ("GIF frames 6",2DArray)="" {}
 _Ends5 ("Frame timing 6",2D)="white" {}
 _Mask5 ("Painted spot 6",2D)="black" {}
 _Info5 ("Frames duration speed brightness 6",Vector)=(1,1,1,1)
 _Layout5 ("Size and center 6",Vector)=(1,1,.5,.5)
 _Rotation5 ("Rotation 6",Float)=0
 _Frames6 ("GIF frames 7",2DArray)="" {}
 _Ends6 ("Frame timing 7",2D)="white" {}
 _Mask6 ("Painted spot 7",2D)="black" {}
 _Info6 ("Frames duration speed brightness 7",Vector)=(1,1,1,1)
 _Layout6 ("Size and center 7",Vector)=(1,1,.5,.5)
 _Rotation6 ("Rotation 7",Float)=0
 _Frames7 ("GIF frames 8",2DArray)="" {}
 _Ends7 ("Frame timing 8",2D)="white" {}
 _Mask7 ("Painted spot 8",2D)="black" {}
 _Info7 ("Frames duration speed brightness 8",Vector)=(1,1,1,1)
 _Layout7 ("Size and center 8",Vector)=(1,1,.5,.5)
 _Rotation7 ("Rotation 8",Float)=0
}
SubShader {Tags {"Queue"="Geometry" "RenderType"="Opaque"} Pass {CGPROGRAM
#pragma vertex vert
#pragma fragment frag
#pragma target 4.0
#pragma require 2darray
#pragma multi_compile_instancing
#include "UnityCG.cginc"
 sampler2D _MainTex;float _AreaCount,_PlaybackClock;
 UNITY_DECLARE_TEX2DARRAY(_Frames0);UNITY_DECLARE_TEX2D(_Mask0);UNITY_DECLARE_TEX2D_NOSAMPLER(_Ends0);float4 _Info0,_Layout0;float _Rotation0;
 UNITY_DECLARE_TEX2DARRAY_NOSAMPLER(_Frames1);UNITY_DECLARE_TEX2D_NOSAMPLER(_Mask1);UNITY_DECLARE_TEX2D_NOSAMPLER(_Ends1);float4 _Info1,_Layout1;float _Rotation1;
 UNITY_DECLARE_TEX2DARRAY_NOSAMPLER(_Frames2);UNITY_DECLARE_TEX2D_NOSAMPLER(_Mask2);UNITY_DECLARE_TEX2D_NOSAMPLER(_Ends2);float4 _Info2,_Layout2;float _Rotation2;
 UNITY_DECLARE_TEX2DARRAY_NOSAMPLER(_Frames3);UNITY_DECLARE_TEX2D_NOSAMPLER(_Mask3);UNITY_DECLARE_TEX2D_NOSAMPLER(_Ends3);float4 _Info3,_Layout3;float _Rotation3;
 UNITY_DECLARE_TEX2DARRAY_NOSAMPLER(_Frames4);UNITY_DECLARE_TEX2D_NOSAMPLER(_Mask4);UNITY_DECLARE_TEX2D_NOSAMPLER(_Ends4);float4 _Info4,_Layout4;float _Rotation4;
 UNITY_DECLARE_TEX2DARRAY_NOSAMPLER(_Frames5);UNITY_DECLARE_TEX2D_NOSAMPLER(_Mask5);UNITY_DECLARE_TEX2D_NOSAMPLER(_Ends5);float4 _Info5,_Layout5;float _Rotation5;
 UNITY_DECLARE_TEX2DARRAY_NOSAMPLER(_Frames6);UNITY_DECLARE_TEX2D_NOSAMPLER(_Mask6);UNITY_DECLARE_TEX2D_NOSAMPLER(_Ends6);float4 _Info6,_Layout6;float _Rotation6;
 UNITY_DECLARE_TEX2DARRAY_NOSAMPLER(_Frames7);UNITY_DECLARE_TEX2D_NOSAMPLER(_Mask7);UNITY_DECLARE_TEX2D_NOSAMPLER(_Ends7);float4 _Info7,_Layout7;float _Rotation7;

struct appdata{float4 vertex:POSITION;float2 uv:TEXCOORD0;UNITY_VERTEX_INPUT_INSTANCE_ID};
struct v2f{float4 pos:SV_POSITION;float2 uv:TEXCOORD0;UNITY_VERTEX_OUTPUT_STEREO};
v2f vert(appdata v){v2f o;UNITY_SETUP_INSTANCE_ID(v);UNITY_INITIALIZE_OUTPUT(v2f,o);UNITY_INITIALIZE_VERTEX_OUTPUT_STEREO(o);o.pos=UnityObjectToClipPos(v.vertex);o.uv=v.uv;return o;}
float4 area0(float2 uv,float clock){float2 p=uv-_Layout0.zw;float sine,cosine;sincos(-_Rotation0,sine,cosine);p=float2(cosine*p.x-sine*p.y,sine*p.x+cosine*p.y)/_Layout0.xy+.5;float inside=step(0,p.x)*step(p.x,1)*step(0,p.y)*step(p.y,1);float t=frac(clock*_Info0.z/_Info0.y)*_Info0.y;int low=0,high=(int)_Info0.x-1;[unroll]for(int k=0;k<8;k++){int mid=(low+high)/2;float end=_Ends0.Load(int3(mid,0,0)).r;if(t<end)high=mid;else low=min(mid+1,(int)_Info0.x-1);}float4 result=UNITY_SAMPLE_TEX2DARRAY_SAMPLER(_Frames0,_Frames0,float3(p,low));result.rgb*=_Info0.w;result.a*=inside*UNITY_SAMPLE_TEX2D_SAMPLER(_Mask0,_Mask0,uv).r;return result;}
float4 area1(float2 uv,float clock){float2 p=uv-_Layout1.zw;float sine,cosine;sincos(-_Rotation1,sine,cosine);p=float2(cosine*p.x-sine*p.y,sine*p.x+cosine*p.y)/_Layout1.xy+.5;float inside=step(0,p.x)*step(p.x,1)*step(0,p.y)*step(p.y,1);float t=frac(clock*_Info1.z/_Info1.y)*_Info1.y;int low=0,high=(int)_Info1.x-1;[unroll]for(int k=0;k<8;k++){int mid=(low+high)/2;float end=_Ends1.Load(int3(mid,0,0)).r;if(t<end)high=mid;else low=min(mid+1,(int)_Info1.x-1);}float4 result=UNITY_SAMPLE_TEX2DARRAY_SAMPLER(_Frames1,_Frames0,float3(p,low));result.rgb*=_Info1.w;result.a*=inside*UNITY_SAMPLE_TEX2D_SAMPLER(_Mask1,_Mask0,uv).r;return result;}
float4 area2(float2 uv,float clock){float2 p=uv-_Layout2.zw;float sine,cosine;sincos(-_Rotation2,sine,cosine);p=float2(cosine*p.x-sine*p.y,sine*p.x+cosine*p.y)/_Layout2.xy+.5;float inside=step(0,p.x)*step(p.x,1)*step(0,p.y)*step(p.y,1);float t=frac(clock*_Info2.z/_Info2.y)*_Info2.y;int low=0,high=(int)_Info2.x-1;[unroll]for(int k=0;k<8;k++){int mid=(low+high)/2;float end=_Ends2.Load(int3(mid,0,0)).r;if(t<end)high=mid;else low=min(mid+1,(int)_Info2.x-1);}float4 result=UNITY_SAMPLE_TEX2DARRAY_SAMPLER(_Frames2,_Frames0,float3(p,low));result.rgb*=_Info2.w;result.a*=inside*UNITY_SAMPLE_TEX2D_SAMPLER(_Mask2,_Mask0,uv).r;return result;}
float4 area3(float2 uv,float clock){float2 p=uv-_Layout3.zw;float sine,cosine;sincos(-_Rotation3,sine,cosine);p=float2(cosine*p.x-sine*p.y,sine*p.x+cosine*p.y)/_Layout3.xy+.5;float inside=step(0,p.x)*step(p.x,1)*step(0,p.y)*step(p.y,1);float t=frac(clock*_Info3.z/_Info3.y)*_Info3.y;int low=0,high=(int)_Info3.x-1;[unroll]for(int k=0;k<8;k++){int mid=(low+high)/2;float end=_Ends3.Load(int3(mid,0,0)).r;if(t<end)high=mid;else low=min(mid+1,(int)_Info3.x-1);}float4 result=UNITY_SAMPLE_TEX2DARRAY_SAMPLER(_Frames3,_Frames0,float3(p,low));result.rgb*=_Info3.w;result.a*=inside*UNITY_SAMPLE_TEX2D_SAMPLER(_Mask3,_Mask0,uv).r;return result;}
float4 area4(float2 uv,float clock){float2 p=uv-_Layout4.zw;float sine,cosine;sincos(-_Rotation4,sine,cosine);p=float2(cosine*p.x-sine*p.y,sine*p.x+cosine*p.y)/_Layout4.xy+.5;float inside=step(0,p.x)*step(p.x,1)*step(0,p.y)*step(p.y,1);float t=frac(clock*_Info4.z/_Info4.y)*_Info4.y;int low=0,high=(int)_Info4.x-1;[unroll]for(int k=0;k<8;k++){int mid=(low+high)/2;float end=_Ends4.Load(int3(mid,0,0)).r;if(t<end)high=mid;else low=min(mid+1,(int)_Info4.x-1);}float4 result=UNITY_SAMPLE_TEX2DARRAY_SAMPLER(_Frames4,_Frames0,float3(p,low));result.rgb*=_Info4.w;result.a*=inside*UNITY_SAMPLE_TEX2D_SAMPLER(_Mask4,_Mask0,uv).r;return result;}
float4 area5(float2 uv,float clock){float2 p=uv-_Layout5.zw;float sine,cosine;sincos(-_Rotation5,sine,cosine);p=float2(cosine*p.x-sine*p.y,sine*p.x+cosine*p.y)/_Layout5.xy+.5;float inside=step(0,p.x)*step(p.x,1)*step(0,p.y)*step(p.y,1);float t=frac(clock*_Info5.z/_Info5.y)*_Info5.y;int low=0,high=(int)_Info5.x-1;[unroll]for(int k=0;k<8;k++){int mid=(low+high)/2;float end=_Ends5.Load(int3(mid,0,0)).r;if(t<end)high=mid;else low=min(mid+1,(int)_Info5.x-1);}float4 result=UNITY_SAMPLE_TEX2DARRAY_SAMPLER(_Frames5,_Frames0,float3(p,low));result.rgb*=_Info5.w;result.a*=inside*UNITY_SAMPLE_TEX2D_SAMPLER(_Mask5,_Mask0,uv).r;return result;}
float4 area6(float2 uv,float clock){float2 p=uv-_Layout6.zw;float sine,cosine;sincos(-_Rotation6,sine,cosine);p=float2(cosine*p.x-sine*p.y,sine*p.x+cosine*p.y)/_Layout6.xy+.5;float inside=step(0,p.x)*step(p.x,1)*step(0,p.y)*step(p.y,1);float t=frac(clock*_Info6.z/_Info6.y)*_Info6.y;int low=0,high=(int)_Info6.x-1;[unroll]for(int k=0;k<8;k++){int mid=(low+high)/2;float end=_Ends6.Load(int3(mid,0,0)).r;if(t<end)high=mid;else low=min(mid+1,(int)_Info6.x-1);}float4 result=UNITY_SAMPLE_TEX2DARRAY_SAMPLER(_Frames6,_Frames0,float3(p,low));result.rgb*=_Info6.w;result.a*=inside*UNITY_SAMPLE_TEX2D_SAMPLER(_Mask6,_Mask0,uv).r;return result;}
float4 area7(float2 uv,float clock){float2 p=uv-_Layout7.zw;float sine,cosine;sincos(-_Rotation7,sine,cosine);p=float2(cosine*p.x-sine*p.y,sine*p.x+cosine*p.y)/_Layout7.xy+.5;float inside=step(0,p.x)*step(p.x,1)*step(0,p.y)*step(p.y,1);float t=frac(clock*_Info7.z/_Info7.y)*_Info7.y;int low=0,high=(int)_Info7.x-1;[unroll]for(int k=0;k<8;k++){int mid=(low+high)/2;float end=_Ends7.Load(int3(mid,0,0)).r;if(t<end)high=mid;else low=min(mid+1,(int)_Info7.x-1);}float4 result=UNITY_SAMPLE_TEX2DARRAY_SAMPLER(_Frames7,_Frames0,float3(p,low));result.rgb*=_Info7.w;result.a*=inside*UNITY_SAMPLE_TEX2D_SAMPLER(_Mask7,_Mask0,uv).r;return result;}
float4 frag(v2f i):SV_Target{UNITY_SETUP_STEREO_EYE_INDEX_POST_VERTEX(i);float3 color=tex2D(_MainTex,i.uv).rgb;float clock=_PlaybackClock>=0?_PlaybackClock:_Time.y;
 if(_AreaCount>0.5){float4 gif=area0(i.uv,clock);color=lerp(color,gif.rgb,gif.a);}
 if(_AreaCount>1.5){float4 gif=area1(i.uv,clock);color=lerp(color,gif.rgb,gif.a);}
 if(_AreaCount>2.5){float4 gif=area2(i.uv,clock);color=lerp(color,gif.rgb,gif.a);}
 if(_AreaCount>3.5){float4 gif=area3(i.uv,clock);color=lerp(color,gif.rgb,gif.a);}
 if(_AreaCount>4.5){float4 gif=area4(i.uv,clock);color=lerp(color,gif.rgb,gif.a);}
 if(_AreaCount>5.5){float4 gif=area5(i.uv,clock);color=lerp(color,gif.rgb,gif.a);}
 if(_AreaCount>6.5){float4 gif=area6(i.uv,clock);color=lerp(color,gif.rgb,gif.a);}
 if(_AreaCount>7.5){float4 gif=area7(i.uv,clock);color=lerp(color,gif.rgb,gif.a);}
return float4(color,1);}
ENDCG
}}
Fallback Off
}
