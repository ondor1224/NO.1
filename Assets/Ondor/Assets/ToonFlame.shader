Shader "Custom/ToonFlame"
{
    Properties
    {
        [HDR] _FlameColor ("Flame Color", Color) = (0.1, 0.6, 1.0, 1)
        _OutlineColor ("Outline Color", Color) = (0, 0, 0, 1)
        _OutlineWidth ("Outline Width", Range(0.0, 0.3)) = 0.08
        _Speed ("Scroll Speed", Float) = 8.0
        _NoiseScale ("Noise Scale", Float) = 8.0
        _Cutoff ("Toon Cutoff", Range(0.01, 1.0)) = 0.25
        _WobbleAmount ("Wobble Amount", Range(0.0, 0.5)) = 0.12
        _WobbleSpeed ("Wobble Speed", Float) = 15.0
    }
    SubShader
    {
        Tags { "Queue"="Transparent" "RenderType"="Transparent" }
        Blend SrcAlpha OneMinusSrcAlpha
        Cull Off
        ZWrite Off

        Pass
        {
            CGPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #include "UnityCG.cginc"

            struct appdata
            {
                float4 vertex : POSITION;
                float2 uv : TEXCOORD0;
            };

            struct v2f
            {
                float2 uv : TEXCOORD0;
                float4 vertex : SV_POSITION;
            };

            float4 _FlameColor;
            float4 _OutlineColor;
            float _OutlineWidth;
            float _Speed;
            float _NoiseScale;
            float _Cutoff;
            float _WobbleAmount;
            float _WobbleSpeed;

            float hash(float2 p) { return frac(sin(dot(p, float2(127.1, 311.7))) * 43758.5453123); }
            float noise(float2 p)
            {
                float2 i = floor(p);
                float2 f = frac(p);
                f = f * f * (3.0 - 2.0 * f);
                return lerp(lerp(hash(i), hash(i + float2(1, 0)), f.x),
                            lerp(hash(i + float2(0, 1)), hash(i + float2(1, 1)), f.x), f.y);
            }

            v2f vert (appdata v)
            {
                v2f o;
                float taper = saturate(1.0 - v.uv.y * 0.85);
                v.vertex.xy *= taper;

                float wave = sin(_Time.y * _WobbleSpeed - v.uv.y * 6.0);
                float wave2 = cos(_Time.y * (_WobbleSpeed * 0.8) - v.uv.y * 4.0);
                v.vertex.x += wave * _WobbleAmount * v.uv.y;
                v.vertex.y += wave2 * (_WobbleAmount * 0.5) * v.uv.y;

                o.vertex = UnityObjectToClipPos(v.vertex);
                o.uv = v.uv;
                return o;
            }

            fixed4 frag (v2f i) : SV_Target
            {
                float2 scrolledUV = i.uv * float2(_NoiseScale * 1.5, _NoiseScale * 0.35);
                scrolledUV.y -= _Time.y * _Speed;

                float n = noise(scrolledUV) * 0.65 + noise(scrolledUV * 2.3) * 0.35;
                float gradient = pow(1.0 - i.uv.y, 1.2);
                float mask = n * gradient;

                float outerAlpha = step(_Cutoff, mask);
                float innerFlame = step(_Cutoff + _OutlineWidth, mask);

                fixed3 finalColor = lerp(_OutlineColor.rgb, _FlameColor.rgb, innerFlame);
                return float4(finalColor, outerAlpha * _FlameColor.a);
            }
            ENDCG
        }
    }
}