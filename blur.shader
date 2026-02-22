#version 330

in vec2 fragTexCoord;
out vec4 finalColor;

uniform sampler2D texture0;
uniform vec2 res;

in vec2 pos;

uniform float sigma;

//to know the present x is gl_FragCoord.x, same thing with y
void main(){
	
    /*finalColor = vec4(sin(pos.x) , sin(pos.x), cos(pos.y) , 1.0); // default Yellow

    if (pos.x < 0.0)
    {
        finalColor = vec4(0.0, 0.0, 1.0, 1.0); // Blue
    }*/
	//vec2 nPos = pos;
	//nPos.y = 1.0 - pos.y;
	//float sigma = 10.0;
	
	
	vec4 sum = vec4(0.0);
	float dev = 0.0;
	for(float i = -sigma ; i <= sigma  ;  i++ ){
		//if(pos.y + i < 0.0 || pos.y + i > 1.0)continue;
		
		for( float ii = -sigma;  ii <= sigma ;  ii++ ){
			vec2 _p = vec2(ii , i) * 1.0/res +pos;
			
			if(_p.x > 0.0 && _p.y >0.0 && _p.x < 1.0 && _p.y < 1.0){
				float d = sin(((i + sigma) / 2.0)*(3.14/sigma) )* sin(((ii + sigma) / 2.0)*(3.14/sigma));
				sum += texture2D(texture0,_p)   * d;
				dev+=d;
				
			}
		}
	}
	finalColor = sum / dev;
}

