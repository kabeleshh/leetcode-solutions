class Solution {
    public int maximum69Number (int num) {
        char[] arr = Integer.toString(num).toCharArray();
        StringBuilder str = new StringBuilder();
        boolean c = true;
        
        for(char a:arr){
            if(a=='6' && c){
                str.append('9');
                c = false;
            }
            else{
                str.append(a);
            }
        }
        return Integer.parseInt(str.toString());
    }
}