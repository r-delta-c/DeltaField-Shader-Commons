float mod(float x, float y){
    return x-y*floor(x/y);
}
float2 mod(float2 x, float y){
    return x-y*floor(x/y);
}
float3 mod(float3 x, float y){
    return x-y*floor(x/y);
}
float4 mod(float4 x, float y){
    return x-y*floor(x/y);
}

float triloop(float x){
    return abs(mod(x-1.0,2.0)-1.0);
}
float2 triloop(float2 x){
    return abs(mod(x-1.0,2.0)-1.0);
}
float3 triloop(float3 x){
    return abs(mod(x-1.0,2.0)-1.0);
}
float4 triloop(float4 x){
    return abs(mod(x-1.0,2.0)-1.0);
}


float InverseBias01(float x, float t){
    return x*t-(t-1.0)*0.5;
}

float EaseInOutPow(float x, float p){
    return x < 0.5 ? pow(x*2.0,p)*0.5 : 1.0-pow(x*-2.0+2.0,p)*0.5;
}
float2 EaseInOutPow(float2 x, float p){
    return x < 0.5 ? pow(x*2.0,p)*0.5 : 1.0-pow(x*-2.0+2.0,p)*0.5;
}
float3 EaseInOutPow(float3 x, float p){
    return x < 0.5 ? pow(x*2.0,p)*0.5 : 1.0-pow(x*-2.0+2.0,p)*0.5;
}
float4 EaseInOutPow(float4 x, float p){
    return x < 0.5 ? pow(x*2.0,p)*0.5 : 1.0-pow(x*-2.0+2.0,p)*0.5;
}

float EaseInvertInOutPow(float x, float p){
    return x > 0.5 ? pow(x*2.0-1.0,p)*0.5+0.5 : 1.0-pow(-x*2.0+1.0,p)*0.5-0.5;
}
float2 EaseInvertInOutPow(float2 x, float p){
    return x > 0.5 ? pow(x*2.0-1.0,p)*0.5+0.5 : 1.0-pow(-x*2.0+1.0,p)*0.5-0.5;
}
float3 EaseInvertInOutPow(float3 x, float p){
    return x > 0.5 ? pow(x*2.0-1.0,p)*0.5+0.5 : 1.0-pow(-x*2.0+1.0,p)*0.5-0.5;
}
float4 EaseInvertInOutPow(float4 x, float p){
    return x > 0.5 ? pow(x*2.0-1.0,p)*0.5+0.5 : 1.0-pow(-x*2.0+1.0,p)*0.5-0.5;
}

float EasePowInOutBias(float x, float p){
    x = saturate(x);
    float r0 = 1.0-pow(1.0-x,abs(p+1.0));
    float r1 = pow(x,abs(b-1.0));
    return p>0.0?r0:r1;
}
