/**
 * a little documentation comment
 */
public class HelloWorldArgs {
    public static void main(String[] args) {
        for(String arg : args){
            // print out each argument from the command line
            // "arg" is the current instance from the array of "args"
            System.out.println(arg);
        }
    }
}
