class Solution {
    public char findTheDifference(String s, String t) {
        if(s.isEmpty()){
            return t.charAt(0);
        }
        char[] ch1 = s.toCharArray();
        char[] ch2 = t.toCharArray();
        Arrays.sort(ch1);
        Arrays.sort(ch2);
        for(int i=0;i<ch1.length;i++){
            if(ch1[i] != ch2[i]){
                return ch2[i];
            }
        }
        return ch2[ch1.length];
    }
}